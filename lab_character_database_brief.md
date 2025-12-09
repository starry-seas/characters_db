# SQL Challenge: Character Database 

## Introduction 

Build a database based on your favourite fictional universe. You could choose Marvel, Star Wars, Harry Potter, Lord of the Rings, or even mix characters from multiple worlds. You can also use real celebrities or public figures if you prefer. 

Your job is to create a working database that tracks the following: 
- Heroes (or main characters) 
- Villains (or opposing forces) 
- Missions (or any form of conflict or event) 
 
The aim is to build your own world in SQL, using Create, Insert, Select, Update, and Delete.

#### Please Include:
1. Three or more tables created

2. Primary key defined in each table

3. Foreign key correctly used

4. Sample data inserted

5. SELECT query used to retrieve data

6. JOIN used to combine tables

### Step 1: Create a Database  
Create a database and select it. Think of a name related to your chosen world. For example: 
- StarWars_DB 
- HeroHQ 
- FantasyWorld 
 
Set up a SQL file to create your tables.

You need to create three tables (here are some ideas): 
- One for heroes (or protagonists) 
- One for villains (or antagonists) 
- One for missions or events that involve both 
 
Each table should have a Primary Key. The missions table should connect heroes and villains using Foreign Keys. 

> 🎯 You could use an ERD to plan out your database!
 
Suggestions: 
- Heroes might have: ID, real name, alias, power 
- Villains might have: ID, name, threat level 
- Missions might have: ID, hero ID, villain ID, outcome 
 
Write CREATE TABLE commands using appropriate data types, like INT, VARCHAR, and DATE. 

### Step 2: Insert Sample Data 
Add at least two heroes, two villains, and two missions. 
 
Tips: 
- Use characters from your chosen world 
- Keep values realistic and fun 
- Use INSERT INTO with both the column list and values 
 
Think about: What powers your heroes have? What kind of threat the villain poses? What was the outcome of the mission? 

### Step 3: Read Data (SELECT) 
Use SELECT statements to retrieve and explore your data. 
 
Try the following: 
- View all records in each table 
- Filter records using WHERE (e.g. only show missions that were successful) 
- Use LIKE to search for characters by partial name (e.g. names starting with 'S') 
- Use ORDER BY to sort your heroes by name or power 
- Use a suitable JOIN statement to return all villans and heroes invloved in a particular mission.

### (Optional) Step 4: Update Data 
Imagine something has changed in your world. Perhaps a villain became more dangerous or a hero got a new power. 
 
Use the UPDATE command to change one or more fields in a record. 
Hint: You’ll need a WHERE clause to target the right row. 

### (Optional) Step 5: Delete Data 
Something went wrong. A mission failed and needs to be removed. 
 
Use the DELETE FROM command with a WHERE clause to remove a record. 
 
Be careful not to delete everything by accident. 