-- ============================================
-- OSRS Loot Simulator — seed.sql
-- Corrupted Gauntlet
-- ============================================
-- Run AFTER schema.sql.
-- Populates bosses, loot_tables, items,
-- and loot_table_entries for CG.
-- ============================================


-- ============================================
-- 1. BOSS
-- ============================================

INSERT INTO bosses (id, name, description, wiki_url)
VALUES (
    1,
    'Corrupted Gauntlet',
    'An corrupted version of the Gauntlet found in Prifddinas. Final boss is the Corrupted Hunllef.',
    'https://oldschool.runescape.wiki/w/Corrupted_Gauntlet'
);


-- ============================================
-- 2. LOOT TABLES
-- ============================================

-- Main table: 3 weighted rolls per completion
INSERT INTO loot_tables (id, boss_id, table_type, rolls_per_completion)
VALUES (1, 1, 'main', 3);

-- Tertiary table: each item rolls independently
INSERT INTO loot_tables (id, boss_id, table_type, rolls_per_completion)
VALUES (2, 1, 'tertiary', NULL);


-- ============================================
-- 3. ITEMS
-- ============================================

-- Main table items (24)
INSERT INTO items (id, name) VALUES (1,  'Rune full helm');
INSERT INTO items (id, name) VALUES (2,  'Rune chainbody');
INSERT INTO items (id, name) VALUES (3,  'Rune platebody');
INSERT INTO items (id, name) VALUES (4,  'Rune platelegs');
INSERT INTO items (id, name) VALUES (5,  'Rune plateskirt');
INSERT INTO items (id, name) VALUES (6,  'Rune halberd');
INSERT INTO items (id, name) VALUES (7,  'Rune pickaxe');
INSERT INTO items (id, name) VALUES (8,  'Dragon halberd');
INSERT INTO items (id, name) VALUES (9,  'Cosmic rune');
INSERT INTO items (id, name) VALUES (10, 'Nature rune');
INSERT INTO items (id, name) VALUES (11, 'Law rune');
INSERT INTO items (id, name) VALUES (12, 'Chaos rune');
INSERT INTO items (id, name) VALUES (13, 'Death rune');
INSERT INTO items (id, name) VALUES (14, 'Blood rune');
INSERT INTO items (id, name) VALUES (15, 'Mithril arrow');
INSERT INTO items (id, name) VALUES (16, 'Adamant arrow');
INSERT INTO items (id, name) VALUES (17, 'Rune arrow');
INSERT INTO items (id, name) VALUES (18, 'Dragon arrow');
INSERT INTO items (id, name) VALUES (19, 'Uncut sapphire');
INSERT INTO items (id, name) VALUES (20, 'Uncut emerald');
INSERT INTO items (id, name) VALUES (21, 'Uncut ruby');
INSERT INTO items (id, name) VALUES (22, 'Uncut diamond');
INSERT INTO items (id, name) VALUES (23, 'Coins');
INSERT INTO items (id, name) VALUES (24, 'Battlestaff');

-- Tertiary table items (5)
INSERT INTO items (id, name) VALUES (25, 'Elite clue scroll');
INSERT INTO items (id, name) VALUES (26, 'Crystal weapon seed');
INSERT INTO items (id, name) VALUES (27, 'Crystal armour seed');
INSERT INTO items (id, name) VALUES (28, 'Enhanced crystal weapon seed');
INSERT INTO items (id, name) VALUES (29, 'Youngllef');


-- ============================================
-- 4. LOOT TABLE ENTRIES
-- ============================================
-- Main table entries (loot_table_id = 1)
-- weight, min_qty, max_qty populated
-- chance_num and chance_den left NULL
-- ============================================

INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 1,  3,      5,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 2,  2,      3,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 3,  2,      2,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 4,  2,      3,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 5,  2,      3,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 6,  2,      3,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 7,  2,      3,      1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 8,  1,      2,      0.5);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 9,  175,    250,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 10, 125,    150,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 11, 100,    150,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 12, 200,    350,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 13, 125,    175,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 14, 100,    150,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 15, 1000,   1500,   1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 16, 500,    750,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 17, 250,    450,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 18, 50,     100,    1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 19, 25,     65,     1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 20, 15,     60,     1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 21, 10,     40,     1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 22, 5,      15,     1.0);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 23, 75000,  150000, 1.5);
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (1, 24, 8,      12,     1.0);

-- ============================================
-- Tertiary table entries (loot_table_id = 2)
-- chance_num and chance_den populated
-- weight, min_qty, max_qty left NULL
-- ============================================

INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (2, 25, 1, 20);
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (2, 26, 1, 50);
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (2, 27, 1, 50);
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (2, 28, 1, 400);
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (2, 29, 1, 800);