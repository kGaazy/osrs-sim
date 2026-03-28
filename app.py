# ============================================
# OSRS Loot Simulator — app.py
# ============================================
# This is the heart of the Flask application.
# It handles three things:
#   1. Connecting to the database
#   2. Running the loot simulation logic
#   3. Serving the single page to the browser
# ============================================

import sqlite3
import random
from collections import Counter
from os import path
from flask import Flask, render_template, request
import os

# ============================================
# APP SETUP
# ============================================
# Flask(__name__) tells Flask that this file
# is the main application file. It uses this
# to know where to look for the templates folder.

app = Flask(__name__)

# This is the filename of your database.
# As long as database.db sits in the same
# folder as app.py, Flask will find it.

DB = os.path.join(os.path.dirname(__file__), 'database.db')


# ============================================
# DATABASE HELPER
# ============================================
# Rather than writing sqlite3.connect() in
# every route, we create one reusable function.
# Any route that needs the database just calls
# get_db() instead of repeating the same code.

def get_db():
    con = sqlite3.connect(DB)

    # row_factory lets you access columns by name
    # instead of by index position.
    # Without it:  row[0], row[1], row[2]
    # With it:     row['name'], row['weight']
    con.row_factory = sqlite3.Row

    return con


# ============================================
# DATABASE INITIALISATION
# ============================================
# This function runs schema.sql and seed files
# if the database doesn't exist yet.
# Useful if someone clones your project fresh
# and doesn't have DB Browser to set it up.

def init_db():
    if not path.exists(DB):
        con = get_db()
        with open('schema.sql') as f:
            con.executescript(f.read())
        with open('seed.sql') as f:
            con.executescript(f.read())
        with open('seed_zulrah.sql') as f:
            con.executescript(f.read())
        con.commit()
        con.close()


# ============================================
# SIMULATION LOGIC
# ============================================
# These functions replicate your original Python
# sim, but instead of reading from hardcoded
# lists, they read from the database.
# ============================================


def roll_weighted(entries):
    # entries is a list of rows from loot_table_entries
    # Each row has: item name, min_qty, max_qty, weight

    # Step 1: Build a weighted pool
    # We multiply each item's weight by 10 to avoid
    # float issues (e.g. 0.5 becomes 5, 1.0 becomes 10)
    pool = []
    for entry in entries:
        slots = int(entry['weight'] * 10)
        for _ in range(slots):
            pool.append(entry)

    # Step 2: Pick a random item from the pool
    chosen = random.choice(pool)

    # Step 3: Roll a random quantity between min and max
    qty = random.randint(chosen['min_qty'], chosen['max_qty'])

    return chosen['item_name'], qty


def roll_tertiary(entries):
    # Tertiary and unique drops each roll independently.
    # Every item gets its own separate chance, unlike
    # the main table where only one item is picked.
    drops = []
    for entry in entries:
        if random.randint(1, entry['chance_den']) <= entry['chance_num']:
            drops.append((entry['item_name'], 1))
    return drops


def run_simulation(boss_id, completions):
    # ----------------------------------------
    # This is the main simulation function.
    # It queries the database for this boss's
    # loot tables, then simulates X completions.
    # ----------------------------------------

    con = get_db()
    command = con.cursor()

    # Fetch all loot tables for this boss
    command.execute("""
        SELECT id, table_type, rolls_per_completion
        FROM loot_tables
        WHERE boss_id = ?
    """, (boss_id,))
    tables = command.fetchall()

    # For each loot table, fetch its entries joined
    # with the items table so we get item names too.
    # We separate them by type ready for simulation.
    always_entries   = []
    main_entries     = []
    unique_entries   = []
    tertiary_entries = []

    for table in tables:
        command.execute("""
            SELECT
                i.name      AS item_name,
                e.min_qty,
                e.max_qty,
                e.weight,
                e.chance_num,
                e.chance_den,
                lt.rolls_per_completion
            FROM loot_table_entries e
            JOIN items i ON i.id = e.item_id
            JOIN loot_tables lt ON lt.id = e.loot_table_id
            WHERE e.loot_table_id = ?
        """, (table['id'],))
        entries = command.fetchall()

        if table['table_type'] == 'always':
            always_entries = entries
        elif table['table_type'] == 'main':
            main_entries = entries
        elif table['table_type'] == 'unique':
            unique_entries = entries
        elif table['table_type'] == 'tertiary':
            tertiary_entries = entries

    con.close()

    # ----------------------------------------
    # Run the simulation for X completions
    # Counter() works like a dictionary that
    # automatically starts counts at zero.
    # loot_totals['Coins'] += 50000 just works.
    # ----------------------------------------
    loot_totals = Counter()
    times_seen  = Counter()

    for _ in range(completions):

        # Always drops — guaranteed every kill
        for entry in always_entries:
            qty = random.randint(entry['min_qty'], entry['max_qty'])
            loot_totals[entry['item_name']] += qty
            times_seen[entry['item_name']]  += 1

        # Main table — roll X times based on rolls_per_completion
        if main_entries:
            rolls = main_entries[0]['rolls_per_completion']
            for _ in range(rolls):
                item_name, qty = roll_weighted(main_entries)
                loot_totals[item_name] += qty
                times_seen[item_name]  += 1

        # Unique drops — each item rolls independently
        for item_name, qty in roll_tertiary(unique_entries):
            loot_totals[item_name] += qty
            times_seen[item_name]  += 1

        # Tertiary drops — each item rolls independently
        for item_name, qty in roll_tertiary(tertiary_entries):
            loot_totals[item_name] += qty
            times_seen[item_name]  += 1

    # ----------------------------------------
    # Format results for the template.
    # We return a list of dictionaries so that
    # Jinja2 can loop over them easily in HTML.
    # Sorted by total quantity, highest first.
    # ----------------------------------------
    results = []
    for item_name, total_qty in loot_totals.most_common():
        results.append({
            'name':       item_name,
            'total_qty':  total_qty,
            'times_seen': times_seen[item_name]
        })

    return results


# ============================================
# ROUTES
# ============================================
# A route is a URL that Flask listens for.
# When a user visits that URL, Flask runs the
# function below it and returns the result.
# ============================================


@app.route('/', methods=['GET', 'POST'])
def index():
    # ----------------------------------------
    # This is our only route — the single page.
    #
    # GET  = user just loaded the page
    #        Show the form with boss dropdown,
    #        no results yet.
    #
    # POST = user submitted the form
    #        Run the simulation and show results.
    # ----------------------------------------

    con = get_db()
    command = con.cursor()

    # Always fetch the boss list so the dropdown
    # is populated regardless of GET or POST.
    command.execute("SELECT id, name FROM bosses ORDER BY name")
    bosses = command.fetchall()
    con.close()

    # Default values — nothing selected yet
    results     = []
    selected_boss_id   = None
    selected_boss_name = None
    completions = None

    if request.method == 'POST':
        # request.form contains the data submitted
        # from the HTML form. We grab the boss ID
        # and number of completions the user entered.
        selected_boss_id = int(request.form.get('boss_id'))
        completions      = int(request.form.get('completions'))

        # Look up the boss name for the results header
        con = get_db()
        command = con.cursor()
        command.execute("SELECT name FROM bosses WHERE id = ?", (selected_boss_id,))
        boss_row = command.fetchone()
        con.close()
        selected_boss_name = boss_row['name']

        # Run the simulation and get results
        results = run_simulation(selected_boss_id, completions)

    # render_template() loads index.html from the
    # templates/ folder and passes our variables in.
    # Inside the HTML you can use {{ bosses }},
    # {{ results }}, {{ completions }} etc.
    return render_template(
        'index.html',
        bosses             = bosses,
        results            = results,
        selected_boss_id   = selected_boss_id,
        selected_boss_name = selected_boss_name,
        completions        = completions
    )


# ============================================
# RUN THE APP
# ============================================
# This block only runs when you execute this
# file directly with: python app.py
#
# debug=True means Flask will:
#   - Show detailed errors in the browser
#   - Auto-restart when you save changes
# Turn debug=False when deploying live.
# ============================================

if __name__ == '__main__':
    init_db()
    app.run(debug=False)