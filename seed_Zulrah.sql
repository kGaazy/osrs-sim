-- ============================================
-- OSRS Loot Simulator — seed_zulrah.sql
-- Zulrah
-- ============================================
-- Run AFTER schema.sql and seed.sql.
-- Uses INSERT OR IGNORE on items so existing
-- items from other bosses are safely skipped.
-- ============================================


-- ============================================
-- 1. BOSS
-- ============================================

INSERT INTO bosses (id, name, description, wiki_url)
VALUES (
    2,
    'Zulrah',
    'A solo snake boss found at the Zul-Andra altar. Gives 2 rolls per kill.',
    'https://oldschool.runescape.wiki/w/Zulrah'
);


-- ============================================
-- 2. LOOT TABLES
-- Zulrah has 4 distinct drop mechanics per kill
-- ============================================

-- Always table: guaranteed scales every kill
INSERT INTO loot_tables (id, boss_id, table_type, rolls_per_completion)
VALUES (3, 2, 'always', 1);

-- Main table: 2 weighted rolls per kill (weights are X/249 numerators)
INSERT INTO loot_tables (id, boss_id, table_type, rolls_per_completion)
VALUES (4, 2, 'main', 2);

-- Unique table: independent rolls per kill (1/512 per item)
INSERT INTO loot_tables (id, boss_id, table_type, rolls_per_completion)
VALUES (5, 2, 'unique', NULL);

-- Tertiary table: independent rolls (clue, pet, jar)
INSERT INTO loot_tables (id, boss_id, table_type, rolls_per_completion)
VALUES (6, 2, 'tertiary', NULL);


-- ============================================
-- 3. ITEMS
-- INSERT OR IGNORE skips any item that already
-- exists from another boss seed file
-- ============================================

-- Always drop
INSERT OR IGNORE INTO items (id, name) VALUES (30, 'Zulrah''s scales');

-- Unique table
INSERT OR IGNORE INTO items (id, name) VALUES (31, 'Tanzanite fang');
INSERT OR IGNORE INTO items (id, name) VALUES (32, 'Magic fang');
INSERT OR IGNORE INTO items (id, name) VALUES (33, 'Serpentine visage');
INSERT OR IGNORE INTO items (id, name) VALUES (34, 'Uncut onyx');

-- Mutagens
INSERT OR IGNORE INTO items (id, name) VALUES (35, 'Tanzanite mutagen');
INSERT OR IGNORE INTO items (id, name) VALUES (36, 'Magma mutagen');

-- Weapons and armour (battlestaff & dragon halberd already exist from CGauntlet)
INSERT OR IGNORE INTO items (id, name) VALUES (37, 'Dragon med helm');

-- Herbs
INSERT OR IGNORE INTO items (id, name) VALUES (38, 'Snapdragon');
INSERT OR IGNORE INTO items (id, name) VALUES (39, 'Dwarf weed');
INSERT OR IGNORE INTO items (id, name) VALUES (40, 'Toadflax');
INSERT OR IGNORE INTO items (id, name) VALUES (41, 'Torstol');

-- Seeds
INSERT OR IGNORE INTO items (id, name) VALUES (42, 'Palm tree seed');
INSERT OR IGNORE INTO items (id, name) VALUES (43, 'Papaya tree seed');
INSERT OR IGNORE INTO items (id, name) VALUES (44, 'Calquat tree seed');
INSERT OR IGNORE INTO items (id, name) VALUES (45, 'Magic seed');
INSERT OR IGNORE INTO items (id, name) VALUES (46, 'Toadflax seed');
INSERT OR IGNORE INTO items (id, name) VALUES (47, 'Snapdragon seed');
INSERT OR IGNORE INTO items (id, name) VALUES (48, 'Dwarf weed seed');
INSERT OR IGNORE INTO items (id, name) VALUES (49, 'Torstol seed');
INSERT OR IGNORE INTO items (id, name) VALUES (50, 'Spirit seed');

-- Resources
INSERT OR IGNORE INTO items (id, name) VALUES (51, 'Snakeskin');
INSERT OR IGNORE INTO items (id, name) VALUES (52, 'Runite ore');
INSERT OR IGNORE INTO items (id, name) VALUES (53, 'Pure essence');
INSERT OR IGNORE INTO items (id, name) VALUES (54, 'Yew logs');
INSERT OR IGNORE INTO items (id, name) VALUES (55, 'Adamantite bar');
INSERT OR IGNORE INTO items (id, name) VALUES (56, 'Coal');
INSERT OR IGNORE INTO items (id, name) VALUES (57, 'Dragon bones');
INSERT OR IGNORE INTO items (id, name) VALUES (58, 'Mahogany logs');

-- Shark drop table
INSERT OR IGNORE INTO items (id, name) VALUES (59, 'Raw shark');
INSERT OR IGNORE INTO items (id, name) VALUES (60, 'Shark lure');
INSERT OR IGNORE INTO items (id, name) VALUES (61, 'Manta ray');

-- Other
INSERT OR IGNORE INTO items (id, name) VALUES (62, 'Zul-andra teleport');
INSERT OR IGNORE INTO items (id, name) VALUES (63, 'Antidote++(4)');
INSERT OR IGNORE INTO items (id, name) VALUES (64, 'Dragonstone bolt tips');
INSERT OR IGNORE INTO items (id, name) VALUES (65, 'Grapes');
INSERT OR IGNORE INTO items (id, name) VALUES (66, 'Coconut');
INSERT OR IGNORE INTO items (id, name) VALUES (67, 'Swamp tar');

-- Tertiary
INSERT OR IGNORE INTO items (id, name) VALUES (68, 'Jar of swamp');
INSERT OR IGNORE INTO items (id, name) VALUES (69, 'Pet snakeling');

-- NOTE: These items already exist from seed.sql (CGauntlet) and will be skipped:
-- Battlestaff (id=24), Dragon halberd (id=8), Death rune (id=13),
-- Law rune (id=11), Chaos rune (id=12), Elite clue scroll (id=25)


-- ============================================
-- 4. LOOT TABLE ENTRIES
-- ============================================


-- --------------------------------------------
-- Always table (loot_table_id = 3)
-- Guaranteed scales drop every kill
-- --------------------------------------------

INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight)
VALUES (3, 30, 100, 299, 1.0);


-- --------------------------------------------
-- Main table (loot_table_id = 4)
-- 2 weighted rolls per kill
-- Weights are the X/249 numerators from the wiki
-- Shared items (battlestaff etc) looked up by id
-- --------------------------------------------

-- Weapons and armour
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 24, 10, 10,   10.0); -- Battlestaff (from CGauntlet items)
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 37, 1,  1,    2.0);  -- Dragon med helm
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 8,  1,  1,    2.0);  -- Dragon halberd (from CGauntlet items)

-- Runes
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 13, 250, 250, 12.0); -- Death rune
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 11, 200, 200, 12.0); -- Law rune
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 12, 400, 400, 12.0); -- Chaos rune

-- Herbs
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 38, 10, 10,   2.0);  -- Snapdragon
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 39, 30, 30,   2.0);  -- Dwarf weed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 40, 25, 25,   2.0);  -- Toadflax
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 41, 10, 10,   2.0);  -- Torstol

-- Seeds
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 42, 1, 1,     6.0);  -- Palm tree seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 43, 3, 3,     6.0);  -- Papaya tree seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 44, 2, 2,     6.0);  -- Calquat tree seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 45, 1, 1,     4.0);  -- Magic seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 46, 2, 2,     2.0);  -- Toadflax seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 47, 1, 1,     2.0);  -- Snapdragon seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 48, 2, 2,     2.0);  -- Dwarf weed seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 49, 1, 1,     2.0);  -- Torstol seed
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 50, 1, 1,     1.0);  -- Spirit seed

-- Resources
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 51, 35,   35,   11.0); -- Snakeskin
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 52, 2,    2,    11.0); -- Runite ore
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 53, 1500, 1500, 10.0); -- Pure essence
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 54, 35,   35,   10.0); -- Yew logs
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 35, 1000, 1000, 10.0); -- Flax (also uses mutagen item id)

INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 55, 20,  20,   8.0);  -- Adamantite bar
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 56, 200, 200,  8.0);  -- Coal
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 57, 12,  12,   8.0);  -- Dragon bones
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 58, 50,  50,   8.0);  -- Mahogany logs

-- Shark drop table (effective weights after sub-table calculation)
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 59, 35, 35,   4.5);  -- Raw shark
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 60, 70, 70,   4.5);  -- Shark lure
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 61, 35, 35,   3.0);  -- Manta ray

-- Other
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 62, 4,    4,    15.0); -- Zul-andra teleport
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 63, 10,   10,   9.0);  -- Antidote++(4)
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 64, 12,   12,   8.0);  -- Dragonstone bolt tips
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 65, 250,  250,  6.0);  -- Grapes
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 66, 20,   20,   6.0);  -- Coconut
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 67, 1000, 1000, 5.0);  -- Swamp tar
INSERT INTO loot_table_entries (loot_table_id, item_id, min_qty, max_qty, weight) VALUES (4, 30, 500,  500,  5.0);  -- Zulrah's scales (500 qty variant)


-- --------------------------------------------
-- Unique table (loot_table_id = 5)
-- Independent rolls per kill
-- 2 rolls at 1/1024 each = ~1/512 per kill
-- chance_num=1, chance_den=512
-- --------------------------------------------

INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (5, 31, 1, 512);  -- Tanzanite fang
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (5, 32, 1, 512);  -- Magic fang
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (5, 33, 1, 512);  -- Serpentine visage
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (5, 34, 1, 512);  -- Uncut onyx
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (5, 35, 1, 6554); -- Tanzanite mutagen
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (5, 36, 1, 6554); -- Magma mutagen


-- --------------------------------------------
-- Tertiary table (loot_table_id = 6)
-- Independent rolls, same mechanic as CGauntlet
-- --------------------------------------------

INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (6, 25, 1, 75);   -- Elite clue scroll
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (6, 68, 1, 3000); -- Jar of swamp
INSERT INTO loot_table_entries (loot_table_id, item_id, chance_num, chance_den) VALUES (6, 69, 1, 4000); -- Pet snakeling