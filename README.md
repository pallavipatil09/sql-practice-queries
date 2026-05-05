# 🗄️ SQL Practice Queries  

![SQL](https://img.shields.io/badge/SQL-Practice-blue)
![MySQL](https://img.shields.io/badge/MySQL-Workbench-orange)
![Level](https://img.shields.io/badge/Level-Beginner%20to%20Intermediate-green)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

## 📌 Overview  

This repository contains a collection of **topic-wise SQL queries** designed to strengthen database fundamentals and problem-solving skills.

It covers core SQL concepts from **basic querying to intermediate data analysis**, organized in a clean and structured format for easy learning and revision.

---

## 🛠️ Tools Used  

- SQL  
- MySQL  
- MySQL Workbench  

---

## 📂 Project Structure  
```text
sql_practice_queries
│── sql/
│   ├── database_setup
│   ├── table_creation
│   ├── basic_queries
│
│──README.md
```

---

## 📚 Topics Covered  

- Database Creation  
- Table Creation  
- Primary Key Constraints  
- Foreign Key Constraints  
- Check & Default Constraints  
- INSERT, UPDATE, DELETE  
- SELECT Queries  
- WHERE Filtering  
- DISTINCT  
- ORDER BY  
- LIMIT & OFFSET  
- Aggregate Functions (SUM, COUNT, AVG)  
- GROUP BY  
- HAVING  
- Subqueries  

---

## 📊 Sample Queries  

```sql
SELECT department, COUNT(*) AS total_employees
FROM employe
GROUP BY department;

SELECT city, AVG(salary) AS average_salary
FROM employe
GROUP BY city;

SELECT * 
FROM employe
WHERE department = 'IT'
ORDER BY salary DESC
LIMIT 3;

```
---

## 🎯 Objective

- Strengthen SQL fundamentals
- Practice real-world query scenarios
- Improve data analysis skills
- Prepare for technical interviews

---

## 🌟 Project Highlights

- Topic-wise SQL file organization
- Covers beginner to intermediate concepts
- Includes DDL, DML, constraints, and analysis queries
- Useful for revision and interview preparation

---

##  ▶️ How to Use
- Open MySQL Workbench
- Import SQL files from each folder
- Run queries step by step
- Modify queries for practice

---

## 👩‍💻 Author  
**Pallavi Patil**  
Aspiring Data Analyst | SQL | Excel | Power BI | Python | Tableau

---

## 📬 Connect With Me  
- LinkedIn: www.linkedin.com/in/patilpallavianil

---

## ⭐ If you like this project  
Give it a ⭐ and share your feedback!
