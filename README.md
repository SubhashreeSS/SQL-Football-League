# ⚽ Football League Database Using MySQL

## 📌 Project Overview
This project demonstrates the design and implementation of a relational database for a football league using **MySQL**. It includes three interconnected tables — `Teams`, `Players`, and `MatchStats` — to manage team information, player details, and match performance statistics.

An **EER diagram** was generated using the Reverse Engineering feature in MySQL Workbench to visualize the relationships between the tables.

## 🛠️ Technologies Used
- MySQL
- MySQL Workbench
- SQL

## 🗂️ Database Structure

### 1. Teams
Stores team details, including team ID, team name, city, and founded year.

### 2. Players
Stores player information, including player ID, name, team ID, position, and jersey number.

### 3. MatchStats
Stores match-level statistics, including player ID, match date, goals scored, assists, and minutes played.

## 🔗 Relationships
- **Teams → Players:** One-to-many relationship. One team can have multiple players.
- **Players → MatchStats:** One-to-many relationship. One player can have multiple match records.

Primary keys and foreign keys maintain data integrity and establish relationships between the tables.

## 📊 SQL Concepts Practised
- Database and table creation
- Primary Key and Foreign Key constraints
- `NOT NULL`, `UNIQUE`, `CHECK`, and `DEFAULT` constraints
- `INSERT` and `SELECT` statements
- `INNER JOIN` operations
- Aggregate functions: `COUNT()`, `SUM()`, `AVG()`, `MAX()`, and `MIN()`
- `GROUP BY` and `HAVING`
- `ORDER BY` and `LIMIT`
- Filtering and analyzing football match statistics

## 📈 Analysis Performed
The SQL queries explore questions such as:
- Which players have scored the most goals?
- How many players belong to each team?
- Which teams have the highest total goals and assists?
- How many matches has each player participated in?
- What are the average goals and minutes played?
- Which positions contribute the most goals?

## 🎯 Project Objective
The objective is to strengthen practical SQL skills by designing a relational database, visualizing its structure, and extracting meaningful insights from football statistics.

## 📚 Key Learning Outcomes
- Understanding relational database design
- Visualizing database relationships using EER diagrams
- Applying SQL constraints to maintain data integrity
- Writing queries to combine, summarize, and analyze related data
- Translating business questions into SQL queries

## 🚀 How to Run
1. Open MySQL Workbench.
2. Create or select a database.
3. Execute the SQL script to create the tables and insert sample data.
4. Run the analysis queries to explore football league statistics.
5. Use **Database → Reverse Engineer** in MySQL Workbench to visualize the existing schema as an EER diagram.

---

**Project Type:** SQL Practice Project  
**Domain:** Sports Analytics  
**Author:** Your Name

*Learning SQL through hands-on database design and data analysis.*
## 🖼️ EER Diagram

![Football League EER Diagram](https://github.com/SubhashreeSS/SQL-Football-League/blob/7533e736e0fe0dda7fa0af00b55c6896691f3362/EER%20Diagram.png)
