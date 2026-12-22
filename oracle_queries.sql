-- Law Firm Database (Oracle): 5 business questions
SET LINESIZE 200
SET PAGESIZE 100
COLUMN full_name FORMAT A25

-- Q1. How many cases are there of each type?
SELECT case_type, COUNT(*) AS total_cases
FROM cases
GROUP BY case_type
ORDER BY total_cases DESC;

-- Q2. What is the average duration of a case, by case type?
SELECT case_type, ROUND(AVG(closed_date - opened_date), 1) AS avg_days
FROM cases
WHERE closed_date IS NOT NULL
GROUP BY case_type
ORDER BY avg_days;

-- Q3. What are the total fees, and how much has been collected?
SELECT (SELECT SUM(fee_sar) FROM cases) AS total_fees,
       (SELECT SUM(amount_sar) FROM payments) AS collected
FROM dual;

-- Q4. Which lawyer handles the most cases?
SELECT e.full_name, COUNT(*) AS total_cases
FROM employees e
JOIN case_assignments a ON a.employee_id = e.employee_id
WHERE e.job_type = 'Lawyer'
GROUP BY e.employee_id, e.full_name
ORDER BY total_cases DESC;

-- Q5. Which clients have unpaid balances on closed cases?
SELECT cl.full_name, SUM(c.fee_sar - NVL(p.paid, 0)) AS unpaid_sar
FROM clients cl
JOIN cases c ON c.client_id = cl.client_id
LEFT JOIN (SELECT case_id, SUM(amount_sar) AS paid
           FROM payments
           GROUP BY case_id) p ON p.case_id = c.case_id
WHERE c.closed_date IS NOT NULL
GROUP BY cl.client_id, cl.full_name
HAVING SUM(c.fee_sar - NVL(p.paid, 0)) > 0
ORDER BY unpaid_sar DESC;
