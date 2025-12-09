USE characters_db;

SELECT*FROM characters_data;

-- updating text format to be consistent with rest of table. 
UPDATE characters_data SET hero_name = "March 7th" WHERE id = 2;
UPDATE characters_data SET hero_name = "Dan Heng" WHERE id = 3;
UPDATE characters_data SET hero_name = "Jing Yuan" WHERE id = 20;
UPDATE characters_data SET hero_name = "Silver Wolf" WHERE id = 23;
UPDATE characters_data SET hero_name = "Imbibitor Lunae" WHERE id = 31;

DELETE FROM characters_data
WHERE id = "16";

SELECT*FROM paths;
SELECT*FROM home_locations;

SELECT*FROM character_paths;
-- Duplicate entries, so deleted used delete by row numbers method
WITH CTE AS(
	SELECT character_path_id, id, path_id,
    ROW_NUMBER() 
    OVER(
		PARTITION BY id, path_id
        ORDER BY character_path_id
	)
    RowNum FROM character_paths
)
DELETE FROM character_paths
WHERE character_path_id IN(
	SELECT character_path_id
    FROM CTE WHERE RowNum >1
);

DELETE FROM character_paths
WHERE id ="16";

SELECT*
FROM characters_data
WHERE owned = TRUE
AND rarity = 5;

SELECT*FROM hsr_join_table;

SELECT hero_name, path_name
FROM hsr_join_table
WHERE owned = TRUE
AND rarity = 5;

SELECT path_name, COUNT(*)
FROM hsr_join_table
WHERE owned=TRUE
GROUP BY path_name;

SELECT path_name, aeon_alive
FROM paths
WHERE path_name LIKE "%ty"
AND playable = TRUE;

SELECT path_name, COUNT(*)AS no_of_characters
FROM hsr_join_table
GROUP BY path_name
HAVING COUNT(*) >1;

