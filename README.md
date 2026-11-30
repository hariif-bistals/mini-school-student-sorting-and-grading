# Mini School Student Sorting and Grading (SQL)

A T-SQL project designed to automate student grade evaluations, performance remarks, academic promotion status, and school fee clearance tracking.

## Key SQL Concepts Used
* INNER JOIN: Connects student academic records (student_info) with payment records (school_fees) using student_id.
* Nested Subqueries: Pre-calculates initial exam grades and fee statuses before applying secondary grading logic.
* **Conditional Logic (CASE):** Dynamically categorizes scores (A1–D7), remarks (Excellent–Fail), and fee statuses (Cleared vs. Debtor).
