-- ============================================
-- OSRS Loot Simulator
-- ============================================




-- Stores each boss
CREATE TABLE IF NOT EXISTS bosses (
    id          INTEGER PRIMARY KEY AUTOINCREMENT,
    name        TEXT    NOT NULL UNIQUE,
    description TEXT,
    wiki_url    TEXT
);


-- Each boss can have multiple loot tables
-- e.g. CGauntlet has a 'main' table and a 'tertiary' table
CREATE TABLE IF NOT EXISTS loot_tables (
    id                   INTEGER PRIMARY KEY AUTOINCREMENT,
    boss_id              INTEGER NOT NULL,
    table_type           TEXT    NOT NULL,  -- 'main' or 'tertiary'
    rolls_per_completion INTEGER,           -- 3 for CGauntlet main, NULL for tertiary

    FOREIGN KEY (boss_id) REFERENCES bosses(id)
);


-- Master list of every item in the simulator
CREATE TABLE IF NOT EXISTS items (
    id           INTEGER PRIMARY KEY AUTOINCREMENT,
    name         TEXT    NOT NULL UNIQUE,
    osrs_item_id INTEGER             -- optional, for OSRS API / wiki linking later
);


-- Every row in a loot table
-- Weighted rolls  → populate weight, min_qty, max_qty  (leave chance_num/den NULL)
-- Independent rolls → populate chance_num, chance_den  (leave weight/qty NULL)
CREATE TABLE IF NOT EXISTS loot_table_entries (
    id            INTEGER PRIMARY KEY AUTOINCREMENT,
    loot_table_id INTEGER NOT NULL,
    item_id       INTEGER NOT NULL,

    -- for weighted main table rolls
    min_qty       INTEGER,
    max_qty       INTEGER,
    weight        REAL,

    -- for independent tertiary rolls (e.g. 1/400)
    chance_num    INTEGER,
    chance_den    INTEGER,

    FOREIGN KEY (loot_table_id) REFERENCES loot_tables(id),
    FOREIGN KEY (item_id)       REFERENCES items(id)
);