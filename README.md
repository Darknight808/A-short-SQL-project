# 🧠 SQL Skill Assessment & Performance Analysis

## 📌 Overview
This project focuses on analyzing user performance in a SQL skill assessment system. It evaluates user submissions by tracking correct and incorrect answers and extracts insights using SQL queries.

The goal is to both simulate a scoring system and perform analytical queries to understand user behavior and performance trends.

---

## 🎯 Objectives
- Evaluate SQL query correctness using a scoring system
- Analyze user performance over time
- Identify top performers and struggling users
- Extract meaningful insights from submission data

---

## 🛠 Tools & Technologies
- SQL (SQL Server / PostgreSQL / MySQL)

---

## 🧱 Dataset Description
The dataset contains user submission records, including:
- User IDs
- Submission dates
- Correct / incorrect attempts
- Points awarded

This allows tracking performance at both individual and aggregate levels.

---

## ❓ Key Analytical Questions

### Q1. List All Distinct Users and Their Stats
Retrieve unique users and summarize their activity and performance.

### Q2. Calculate the Daily Average Points for Each User
Analyze consistency and performance trends over time.

### Q3. Find the Top 3 Users with the Most Correct Submissions for Each Day
Identify daily high performers.

### Q4. Find the Top 5 Users with the Highest Number of Incorrect Submissions
Highlight users who may need improvement.

### Q5. Find the Top 10 Performers for Each Week
Track weekly performance leaders.

---

## 💻 SQL Analysis

### 🔹 Example: Daily Average Points
```sql
SELECT user_id, date, AVG(points) AS avg_points
FROM submissions
GROUP BY user_id, date;
