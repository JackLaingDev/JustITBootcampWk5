-- This file contains various SQL Query statements in relation to the characters_db
-- The Queries are based on a set of given tasks during week 5 of the Just IT bootcamp

-- Checks DB connection is correct.
USE characters_db;

-- Drop tables#
DROP TABLE IF EXISTS movie_events;
DROP TABLE IF EXISTS villains;
DROP TABLE IF EXISTS heroes;

-- Build a database based on your favourite fictional universe. You could choose Marvel, Star Wars, Harry Potter, Lord of the Rings, or even mix characters from multiple worlds. You can also use real celebrities or public figures if you prefer.
-- Your job is to create a working database that tracks the following: - Heroes (or main characters) - Villains (or opposing forces) - Missions (or any form of conflict or event)
-- The aim is to build your own world in SQL, using Create, Insert, Select, Update, and Delete.

-- Include
-- Three or more tables created
-- Primary key defined in each table
-- Foreign key correctly used
-- Sample data inserted
-- SELECT query used to retrieve data
-- JOIN used to combine tables

-- Step 1: Create a Database
-- Create a database and select it. Think of a name related to your chosen world. For example: - StarWars_DB - HeroHQ - FantasyWorld
-- Set up a query to create your tables.
-- You need to create three tables: - One for heroes (or protagonists) - One for villains (or antagonists) - One for missions or events that involve both
-- Each table should have a Primary Key. The missions table should connect heroes and villains using Foreign Keys.
-- Suggestions: - Heroes might have: ID, real name, alias, power - Villains might have: ID, name, threat level - Missions might have: ID, hero ID, villain ID, outcome
-- Write CREATE TABLE commands using appropriate data types, like INT, VARCHAR, and DATE.

CREATE TABLE heroes(
    hero_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(45),
    race VARCHAR(45)
)

CREATE TABLE villains(
    villain_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(45),
    race VARCHAR(45)
)

CREATE TABLE movie_events(
    event_id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),

    hero_id INT NOT NULL,
    FOREIGN KEY (hero_id) REFERENCES heroes(hero_id),

    villain_id INT NOT NULL,
    FOREIGN KEY (villain_id) REFERENCES villains(villain_id)
)

-- Step 2: Insert Sample Data
-- Add at least two heroes, two villains, and two missions.
-- Tips: - Use characters from your chosen world - Keep values realistic and fun - Use INSERT INTO with both the column list and values
-- Think about: What powers your heroes have? What kind of threat the villain poses? What was the outcome of the mission?

INSERT INTO heroes (name, race) VALUES
    ('Bilbo Baggins', 'Hobbit'),
    ('Gandalf the Grey', 'Maiar'),
    ('Thorin Oakenshield', 'Dwarf'),
    ('Bard the Bowman', 'Man'),
    ('Legolas Greenleaf', 'Elf'),
    ('Tauriel', 'Elf'),
    ('Kili', 'Dwarf'),
    ('Fili', 'Dwarf'),
    ('Balin', 'Dwarf');

INSERT INTO villains (name, race) VALUES
    ('Smaug', 'Dragon'),
    ('Azog the Defiler', 'Orc'),
    ('The Great Goblin', 'Goblin'),
    ('The Necromancer', 'Maiar'),
    ('Bolg', 'Orc'),
    ('Spiders of Mirkwood', 'Giant Spider');

INSERT INTO movie_events (name, hero_id, villain_id) VALUES
    ('Escape from Goblin Town', 2, 3),         -- Gandalf vs The Great Goblin
    ('Ambush on the Carrock', 3, 2),          -- Thorin vs Azog
    ('Capture in Mirkwood', 7, 6),            -- Kili vs Spiders of Mirkwood
    ('Confrontation at Dol Guldur', 2, 4),    -- Gandalf vs The Necromancer
    ('The Awakening of the Dragon', 1, 1),    -- Bilbo vs Smaug
    ('The Fall of Lake-town', 4, 1),          -- Bard vs Smaug
    ('Duel at Ravenhill', 3, 2),              -- Thorin vs Azog
    ('Bridge Fight at Ravenhill', 5, 5);      -- Legolas vs Bolg

-- Step 3: Read Data (SELECT)
-- Use SELECT statements to retrieve and explore your data.
-- Try the following: - View all records in each table - Filter records using WHERE (e.g. only show missions that were successful) 
SELECT * FROM heroes;
SELECT * FROM villains;
SELECT * FROM movie_events;

SELECT race FROM heroes
WHERE name LIKE "Bilbo Baggins";                     -- Get Bilbo Baggins' race

SELECT name FROM villains
WHERE race LIKE "Goblin";                            -- Get name(s) of Goblin villains

SELECT name FROM heroes
WHERE race LIKE "Dwarf";                             -- Get name(s) of Dwarf heroes

SELECT name FROM movie_events
WHERE hero_id = 1;                                   -- Get Movie Events with Bilbo Baggins(1)

-- Step 4: Update Data
-- Imagine something has changed in your world. Perhaps a villain became more dangerous or a hero got a new power.
-- Use the UPDATE command to change one or more fields in a record. Hint: You’ll need a WHERE clause to target the right row.

UPDATE villains
SET name = 'Sauron'
WHERE name = 'The Necromancer';

SELECT * FROM villains;

--  Step 5: Delete Data
-- Something went wrong. A mission failed and needs to be removed.
-- Use the DELETE FROM command with a WHERE clause to remove a record.
-- Be careful not to delete everything by accident.

DELETE FROM movie_events
WHERE name = 'Ambush on the Carrock';

SELECT * FROM movie_events;

-- (Optional) Step 6: COMMIT and ROLLBACK
-- Now that you've built your character database and used SQL to create, read, update and delete data, it's time to take your skills to the next level.
-- In the real world, developers sometimes need to make multiple changes to a database at once. If one of those changes goes wrong, we don’t want to keep any of them. SQL has two important commands to help with this: COMMIT and ROLLBACK.
-- This is a research and test challenge. You will need to figure out how these commands work and experiment with them in your database.
-- Research how to start a transaction in SQL. What does START TRANSACTION or BEGIN do?
-- Research what COMMIT and ROLLBACK do, and what happens when you use them after an update or delete.
-- In your database, try starting a transaction, make a change, and use ROLLBACK. Check if the change went through.
-- Try the same thing again, but this time use COMMIT after the change. Check if the change was saved.

-- Think About:
-- When would you want to cancel a change in a real application?
-- Why is ROLLBACK important in large systems with many users?

