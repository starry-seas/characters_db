-- CREATE DATABASE characters_db;

USE characters_db;

DROP TABLE IF EXISTS hsr_join_table;
DROP TABLE IF EXISTS character_paths;
DROP TABLE IF EXISTS characters_data;
DROP TABLE IF EXISTS home_locations;
DROP TABLE IF EXISTS paths;

-- characters_data table was created and populated using the data import wizard. Imported data from a JSON file.

CREATE TABLE home_locations(
	location VARCHAR(50) PRIMARY KEY,
    story_order INT
);

CREATE TABLE paths (
	path_id INT AUTO_INCREMENT PRIMARY KEY,
    path_name VARCHAR(50),
    aeon_name VARCHAR(50)
);

CREATE TABLE character_paths (
	character_path_id INT AUTO_INCREMENT PRIMARY KEY,
    id INT,
    path_id INT,
	FOREIGN KEY (id) REFERENCES characters_data(id),
    FOREIGN KEY (path_id) REFERENCES paths(path_id)
);

ALTER TABLE characters_data
-- ADD COLUMN owned BOOLEAN AFTER hero_intro,
ADD COLUMN location VARCHAR(50) AFTER element,
ADD FOREIGN KEY (location) REFERENCES home_locations (location);

UPDATE characters_data
SET owned = TRUE
WHERE id IN (
	1, 2, 3, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 17, 19, 21, 22, 25, 26, 27, 28, 29, 30
);

UPDATE characters_data
SET owned = FALSE
WHERE owned IS NULL;

UPDATE characters_data
SET location = "Herta Space Station"
WHERE id IN(
	9, 17, 19
);

UPDATE characters_data
SET location = "Astral Express"
WHERE id IN(
	1, 2, 3, 4, 5, 31
);

UPDATE characters_data
SET location = "Jarilo-VI"
WHERE id IN (
	7, 8, 10, 11, 12, 14, 15, 30
);

UPDATE characters_data
SET location = "The Xianzhou Luofo"
WHERE id IN(
	18, 20, 24, 25, 26, 27, 28, 29
);

ALTER TABLE paths
ADD COLUMN playable BOOLEAN,
ADD COLUMN aeon_alive BOOLEAN;

ALTER TABLE paths
MODIFY aeon_name VARCHAR(50) AFTER playable; 

INSERT INTO home_locations (location, story_order)
VALUES
	("Herta Space Station", "1"),
    ("Astral Express", "2"),
    ("Jarilo-VI", "3"),
    ("Penacony", "4"),
    ("The Xianzhou Luofu", "5"),
    ("Amphoreus", "6");

INSERT INTO paths(path_name, traits, playable, aeon_name, aeon_alive)
VALUES
	("Elation", NULL, FALSE, "Aha", TRUE),
    ("The Trailblaze", NULL, FALSE, "Akivili", FALSE),
    ("Order", NULL, FALSE, "Ena", FALSE),
    ("Remembrance", NULL, TRUE, "Fuli", TRUE),
    ("Equilibrium", NULL, FALSE, "HooH", TRUE),
    ("Nihility", "Slothful, exhausted, and meaningless", TRUE, "IX", TRUE),
    ("Beauty", NULL, FALSE, "Idrila", FALSE),
    ("The Hunt", "Decisive, ruthless, and vengeful", TRUE, "Lan", TRUE),
    ("Permanence", NULL, FALSE, "Long", FALSE),
    ("Enigmata", NULL, FALSE, "Mythus", TRUE),
    ("Destruction", "Reckless, wrathful, and destructive", TRUE, "Nanook", TRUE),
    ("Erudition", "Thoughtful, logical, and strategic", TRUE, "Nous", TRUE),
    ("Voracity", NULL, FALSE, "Oroboros", FALSE),
    ("Preservation", "Patient, sacrificial, and protective", TRUE, "Qlipoth", TRUE),
    ("Propagation", NULL, FALSE, "Tayzzyronth", FALSE),
    ("Finality", NULL, FALSE, "Terminus", TRUE),
    ("Harmony", "Understanding, supportive, and cooperative", TRUE, "Xipe",TRUE),
    ("Abundance", "Selfless, altruistic, and healing", TRUE, "Yaoshi", TRUE);


SELECT path_id, path_name
FROM paths;

INSERT INTO character_paths (id, path_id)
VALUES
	-- The Remembrance (path_id 4)
    (1, 4), (2, 4),
    -- The Nihility (path_id 6)
    (5, 6), (6, 6), (14, 6),(21, 6),(23, 6),(30, 6),
    -- The Hunt (path_id 8)
	(2, 8),(3, 8),(8, 8),(27, 8),(28, 8),
	-- The Destruction (path_id 11)
    (1, 11),(4, 11),(10, 11),(12, 18),(17, 11),(18, 11),
	-- The Erudition (path_id 12)
	(15, 12),(19, 12),(20, 12),(25, 12),
	-- The Preservation (path_id 14)
	(1, 14),(11, 14),
-- The Harmony (path_id 17)(1, 17),
    (7, 17),(9, 17),(26, 17),(29, 17),
-- The Abundance (path_id 18)
	(13, 18),(22, 18),(24, 18),(31, 18);

CREATE TABLE hsr_join_table
	SELECT 
		characters_data.hero_name,
		paths.path_name,
		characters_data.rarity,
		characters_data.location,
		characters_data.owned
	FROM characters_data
	RIGHT JOIN character_paths
	ON characters_data.id = character_paths.id
	JOIN paths
	ON paths.path_id = character_paths.path_id;