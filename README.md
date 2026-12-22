# Law Firm Database

A relational database for a fictional law firm, built in Oracle SQL. It covers clients, cases, lawyers, arbitrations and payments.

The project started as a database design report at Qassim University. I later revised the design, added clients and payments, and built it in Oracle Database 21c Express Edition.

**All data is synthetic. Names and amounts are not real.**

## ERD

![ERD](erd.png)

## Tables

| Table | What it stores |
|---|---|
| `clients` | Name, type and city |
| `cases` | Client, type, dates and fee |
| `employees` | Name, job and hire date |
| `lawyers` | Degree and receptionist |
| `case_assignments` | Who handles each case |
| `arbitrations` | Case, start date and end date |
| `payments` | Case, date and amount |

## Business rules

- Social service cases go to lawyers with a bachelor's degree, personal cases to master's, and corporate cases to doctorates.
- The president can take any case.
- A bachelor lawyer has one open case at a time.
- Each bachelor lawyer is linked to one receptionist.
- A new arbitration starts only after the current one ends.

The sample data follows these rules. The tables enforce keys, required fields and allowed values, but not every rule above.

## Questions and results

**1. How many cases are there of each type?**

| Case type | Cases |
|---|---|
| Social Service | 74 |
| Personal | 70 |
| Corporate | 45 |

**2. What is the average duration of a closed case?**

| Case type | Average days |
|---|---|
| Social Service | 45.1 |
| Personal | 93.0 |
| Corporate | 151.1 |

**3. What are the total fees, and how much has been collected?**

SAR 2,848,725 of SAR 4,268,600 has been collected (67%).

**4. Which lawyer handles the most cases?**

Maha Alotaibi, with 33 cases.

**5. Which clients have unpaid balances on closed cases?**

36 clients. The largest balance is SAR 113,000 (Demo Company 14).

The queries are in [`oracle_queries.sql`](oracle_queries.sql).

## How to run

Run the files in this order in SQL*Plus or SQL Developer:

1. `oracle_tables.sql` creates the 7 tables.
2. `oracle_data.sql` inserts the sample data.
3. `oracle_queries.sql` answers the 5 questions.
