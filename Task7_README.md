# Task 7: SQL Views

This task is part of the **SQL Developer Internship**.  
The objective is to learn how to create and use **views** in SQL for data abstraction and reusability.

---

##  Steps Done
1. Created two tables: 'Departments' and 'Employees'.
2. Inserted sample data into both tables.
3. Created three types of views:
   - **emp_basic_view** → simple employee details
   - **emp_dept_view** → employee info with department name (using JOIN)
   - **avg_salary_view** → aggregated view showing average salary per department
4. Executed queries on views to demonstrate usage.

---

##  Example Queries
## sql
-- View all employees
SELECT * FROM emp_basic_view;

-- Employees with department info
SELECT * FROM emp_dept_view WHERE salary > 60000;

-- Average salary per department
SELECT * FROM avg_salary_view;
