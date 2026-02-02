# Task 11 – Indexing and Query Performance Optimization

This repository contains the solution for **Task 11 of the SQL Developer Internship**, which focuses on understanding how **indexes improve query performance** and how to analyze query execution using `EXPLAIN`.

The task was completed using MySQL and demonstrates practical performance tuning techniques used in real-world database systems.

---

## Objective

The main objectives of this task are:

- Identify slow-running SQL queries  
- Measure execution time without indexes  
- Create indexes on frequently searched columns  
- Compare performance before and after indexing  
- Analyze execution plans using `EXPLAIN`  
- Understand clustered vs non-clustered indexes  
- Document best practices for indexing  

---

## Tables Used

The following tables were used for performance testing:

- **employees**
- **departments**
- **students**

These tables simulate real-world datasets where performance optimization is critical.

---

## Concepts Implemented

### 1. Identifying Slow Queries
- Executed queries on large datasets without indexes
- Observed full table scans and high execution time

### 2. Index Creation
- Created indexes on commonly searched columns such as:
  - `department_id`
  - `email`
  - `salary`
  - `hire_date`

### 3. Performance Comparison
- Re-ran the same queries after indexing
- Compared execution time and query cost

### 4. Using EXPLAIN
- Used `EXPLAIN` to analyze:
  - Query type
  - Index usage
  - Number of rows scanned
  - Access method

### 5. Clustered vs Non-Clustered Index
- Primary keys act as clustered indexes
- Secondary indexes created using `CREATE INDEX`

### 6. When Indexes Hurt Performance
- Demonstrated that indexes:
  - Slow down INSERT/UPDATE operations
  - Are inefficient on small tables
  - Are unnecessary on low-cardinality columns

---

## Files in This Repository

| File | Description |
|------|------------|
| task11_indexes.sql | SQL file with index creation and EXPLAIN queries |
| screenshots/ | Execution time and EXPLAIN output screenshots |
| README.md | Documentation and explanation |

---

## Tools Used

- MySQL Workbench  
- MySQL 8.x  
- Git & GitHub  

---

## How to Run

1. Open MySQL Workbench  
2. Connect to your database  
3. Ensure the tables exist  
4. Run `task11_indexes.sql`  
5. Observe execution time  
6. Use `EXPLAIN` to analyze performance  
7. Capture screenshots for submission  

---

## Learning Outcomes

After completing this task, I learned:

- How indexing improves query performance  
- How to interpret `EXPLAIN` output  
- How query planners choose indexes  
- When indexing should be avoided  
- How to design scalable SQL queries  

---

## Conclusion

This task provided hands-on experience with **SQL performance tuning fundamentals**. It helped in understanding how database engines optimize queries internally and how developers can significantly improve application performance through proper indexing strategies. These skills are essential for building efficient, scalable, and production-ready database systems.
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 15 06 PM" src="https://github.com/user-attachments/assets/f4b65f14-b25b-4443-b591-f027c77d256e" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 14 55 PM" src="https://github.com/user-attachments/assets/daf13f59-d813-41c7-b758-9e69d54069c8" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 14 15 PM" src="https://github.com/user-attachments/assets/d48076c7-65bf-4ff0-be94-34e35470cbd0" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 13 52 PM" src="https://github.com/user-attachments/assets/b83b9624-cb6b-40b8-aa1c-af477a6e8516" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 13 37 PM" src="https://github.com/user-attachments/assets/81039cd8-6ffe-4e2d-9c32-7a536cb68bc9" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 13 28 PM" src="https://github.com/user-attachments/assets/c6eada2d-5997-401d-88cc-8a74c93524bf" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 13 17 PM" src="https://github.com/user-attachments/assets/e1524ac5-adfe-4035-8b2f-caa9303e2644" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 12 49 PM" src="https://github.com/user-attachments/assets/31052e6e-7118-4231-af69-4612502bd012" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 12 33 PM" src="https://github.com/user-attachments/assets/6e85638a-29e0-4a55-aadb-a837756d8524" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 12 26 PM" src="https://github.com/user-attachments/assets/7f7fbbd9-6f1f-4a1e-9112-36213c4037b1" />
<img width="1440" height="900" alt="Screenshot 2026-02-02 at 9 12 16 PM" src="https://github.com/user-attachments/assets/dcd82cd7-b44d-49e1-b83f-2a84d66d9536" />
