-- Active: 1775629757833@@127.0.0.1@5432@crm@public
CREATE TABLE company (
    id SERIAL PRIMARY KEY,
    company_name VARCHAR(50) NOT NULL,
    industry VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

UPDATE company SET updated_at = current_timestamp WHERE id = 4;

UPDATE company set industry = 'Finance' WHERE id = 8;

UPDATE company set industry = 'IT Services' WHERE id = 4;

SELECT * FROM company;

CREATE TABLE department (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL,
    company_id INT NOT NULL REFERENCES company (id) ON DELETE RESTRICT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM department;

CREATE TABLE employee (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(10) NOT NULL,
    company_id INT NOT NULL REFERENCES company (id) ON DELETE RESTRICT,
    department_id INT NOT NULL REFERENCES department (id) ON DELETE CASCADE,
    role VARCHAR(50) NOT NULL,
    join_date DATE,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM employee;

CREATE TABLE salary (
    id SERIAL PRIMARY KEY,
    employee_id INT NOT NULL REFERENCES employee (id) ON DELETE CASCADE,
    salary_month DATE NOT NULL,
    payment_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM salary;

CREATE TABLE salary_component (
    id SERIAL PRIMARY KEY,
    component_name VARCHAR(50) UNIQUE NOT NULL
);

SELECT * FROM salary_component;

CREATE TABLE salary_details (
    id SERIAL PRIMARY key,
    salary_id INT NOT NULL REFERENCES salary (id) ON DELETE CASCADE,
    component_id INT NOT NULL REFERENCES salary_component (id),
    amount NUMERIC(10, 2) NOT null CHECK (amount >= 0)
);

SELECT * FROM salary_details;

--inserting the data
-- company data details
INSERT INTO
    company (company_name, industry)
VALUES ('TCS', 'IT Services'),
    ('Infosys', 'IT Services'),
    ('Wipro', 'IT Services'),
    (
        'HCL Technologies',
        'Telecom & IT'
    ),
    ('Tech Mahindra', 'Telecom'),
    ('Accenture', 'Consulting'),
    ('Capgemini', 'Consulting'),
    (
        'ICICI Bank',
        'Banking & Finance'
    );

SELECT * FROM company;
-- department data details
INSERT INTO
    department (department_name, company_id)
VALUES ('IT', 1),
    ('HR', 1),
    ('Finance', 1),
    ('IT', 2),
    ('HR', 2),
    ('IT', 3),
    ('Support', 3),
    ('IT', 4),
    ('Finance', 4),
    ('HR', 5),
    ('Consulting', 6),
    ('Consulting', 7),
    ('Banking', 8);

SELECT * FROM department;

--employee data details
INSERT INTO
    employee (
        first_name,
        last_name,
        email,
        phone,
        company_id,
        department_id,
        role,
        join_date
    )
VALUES (
        'Ravi',
        'Kumar',
        'ravi@gmail.com',
        '9120000001',
        1,
        1,
        'Developer',
        '2023-01-10'
    ),
    (
        'Kiran',
        'Reddy',
        'kiran@gmail.com',
        '9230000002',
        1,
        2,
        'HR Manager',
        '2022-05-15'
    ),
    (
        'Anjali',
        'Sharma',
        'anjali@gmail.com',
        '9340000003',
        2,
        4,
        'Developer',
        '2021-07-20'
    ),
    (
        'Vikram',
        'Singh',
        'vikram@gmail.com',
        '9450000004',
        3,
        6,
        'Support',
        '2024-02-01'
    ),
    (
        'Neha',
        'Verma',
        'neha@gmail.com',
        '9560000005',
        4,
        8,
        'Accountant',
        '2023-03-12'
    ),
    (
        'Rahul',
        'Das',
        'rahul@gmail.com',
        '9670000006',
        5,
        10,
        'HR',
        '2022-08-25'
    ),
    (
        'Pooja',
        'Nair',
        'pooja@gmail.com',
        '9780000007',
        6,
        11,
        'Consultant',
        '2023-09-10'
    ),
    (
        'Amit',
        'Joshi',
        'amit@gmail.com',
        '9890000008',
        7,
        12,
        'Consultant',
        '2024-01-05'
    ),
    (
        'Meena',
        'Kumari',
        'meena@gmail.com',
        '9240000011',
        8,
        13,
        'Bank Officer',
        '2025-02-10'
    ),
    (
        'Suresh',
        'Yadav',
        'suresh@gmail.com',
        '9350000012',
        3,
        7,
        'Support',
        '2024-12-20'
    ),
    (
        'Deepika',
        'Rao',
        'deepika@gmail.com',
        '9460000013',
        4,
        8,
        'Developer',
        '2025-03-15'
    ),
    (
        'Manoj',
        'Gupta',
        'manoj@gmail.com',
        '9570000014',
        5,
        10,
        'HR',
        '2023-06-18'
    ),
    (
        'Kavya',
        'Shetty',
        'kavya@gmail.com',
        '9680000015',
        6,
        11,
        'Consultant',
        '2022-10-10'
    ),
    (
        'Ramesh',
        'Naidu',
        'ramesh@gmail.com',
        '9790000016',
        7,
        12,
        'Consultant',
        '2024-04-01'
    ),
    (
        'Lakshmi',
        'Devi',
        'lakshmi@gmail.com',
        '9820000017',
        8,
        13,
        'Bank Officer',
        '2023-08-08'
    ),
    (
        'Pradeep',
        'Kumar',
        'pradeep@gmail.com',
        '9930000018',
        1,
        3,
        'Finance Analyst',
        '2022-09-09'
    ),
    (
        'Divya',
        'Menon',
        'divya@gmail.com',
        '9220000019',
        2,
        4,
        'Developer',
        '2023-12-12'
    ),
    (
        'Nikhil',
        'Shah',
        'nikhil@gmail.com',
        '9330000020',
        3,
        7,
        'Support',
        '2025-01-25'
    ),
    (
        'Harsha',
        'Vardhan',
        'harsha@gmail.com',
        '9440000021',
        4,
        8,
        'Developer',
        '2025-02-20'
    ),
    (
        'Teja',
        'Reddy',
        'teja@gmail.com',
        '9550000022',
        5,
        10,
        'HR',
        '2024-06-10'
    ),
    (
        'Bhavana',
        'Reddy',
        'bhavana@gmail.com',
        '9660000023',
        6,
        11,
        'Consultant',
        '2023-07-07'
    ),
    (
        'Ajay',
        'Kumar',
        'ajay@gmail.com',
        '9770000024',
        7,
        12,
        'Consultant',
        '2022-11-11'
    );

SELECT * FROM employee;
--salary components data details
INSERT INTO
    salary_component (component_name)
VALUES ('Basic'),
    ('HRA'),
    ('Bonus'),
    ('Deduction'),
    ('PF');

SELECT * FROM salary_component;

INSERT INTO
    salary (
        employee_id,
        salary_month,
        payment_date
    )
VALUES (1, '2026-01-01', '2026-01-30'),
    (1, '2026-02-01', '2026-02-27'),
    (2, '2026-01-01', '2026-01-31'),
    (3, '2026-01-01', '2026-01-29'),
    (4, '2026-01-01', '2026-01-30'),
    (5, '2026-01-01', '2026-01-31'),
    (6, '2026-01-01', '2026-01-28'),
    (7, '2026-01-01', '2026-01-30'),
    (8, '2026-01-01', '2026-01-31'),
    (9, '2026-01-01', '2026-01-29'),
    (
        10,
        '2026-02-01',
        '2026-02-28'
    );

SELECT * FROM salary;

INSERT INTO
    salary_details (
        salary_id,
        component_id,
        amount
    )
VALUES (1, 1, 50000),
    (1, 2, 12000),
    (1, 3, 6000),
    (1, 5, 2000),
    (1, 4, 2500),
    (2, 1, 52000),
    (2, 2, 12000),
    (2, 3, 4000),
    (2, 5, 2000),
    (2, 4, 2000),
    (3, 1, 45000),
    (3, 2, 8000),
    (3, 3, 2000),
    (3, 5, 1500),
    (3, 4, 1000),
    (4, 1, 40000),
    (4, 2, 9000),
    (4, 3, 3000),
    (4, 5, 1500),
    (4, 4, 1500),
    (5, 1, 42000),
    (5, 2, 8500),
    (5, 3, 2500),
    (5, 5, 1500),
    (5, 4, 1200),
    (6, 1, 38000),
    (6, 2, 7000),
    (6, 3, 2000),
    (6, 5, 1200),
    (6, 4, 1000),
    (7, 1, 47000),
    (7, 2, 9500),
    (7, 3, 3000),
    (7, 5, 1800),
    (7, 4, 1800),
    (8, 1, 46000),
    (8, 2, 9000),
    (8, 3, 2500),
    (8, 5, 1700),
    (8, 4, 1500),
    (9, 1, 48000),
    (9, 2, 10000),
    (9, 3, 3500),
    (9, 5, 1800),
    (9, 4, 2000),
    (10, 1, 44000),
    (10, 2, 8500),
    (10, 3, 2000),
    (10, 5, 1500),
    (10, 4, 1200),
    (11, 1, 55000),
    (11, 2, 12000),
    (11, 3, 5000),
    (11, 5, 2000),
    (11, 4, 2500);

SELECT * FROM salary_details;

--3.1. Employees List
SELECT * FROM employee;

SELECT id, first_name, last_name, email, role FROM employee;

--3.2. Company list
SELECT * FROM company;

--3.3. Salary list
SELECT * FROM salary;

--3.4. Get Salary Details
SELECT concat( e.first_name, ' ', e.last_name) as full_name, c.company_name, d.department_name,
 s.salary_month, sc.component_name, sd.amount
FROM employee e
    JOIN company c ON c.id = e.company_id 
    JOIN department d ON d.id = e.department_id
    JOIN salary s ON s.employee_id = e.id
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sd.component_id = sc.id
ORDER BY e.id, s.salary_month;

--3.5. How many salary created total
SELECT count(*) as total_salaries FROM salary;

--3.6. How many total employees
SELECT count(*) as total_employees FROM employee;

--3.7. How many Total employees company wise
SELECT count(e.id) as total_employees, c.company_name, c.industry
FROM company c
    JOIN employee e ON e.company_id = c.id
GROUP BY c.company_name, c.industry
ORDER BY total_employees DESC;

--4.1 Get Max Salary of employee
SELECT CONCAT( e.first_name, ' ', e.last_name) AS full_name, s.employee_id, SUM(
        CASE
            WHEN sc.component_name = 'Deduction' THEN - sd.amount
            ELSE sd.amount
        END
    ) AS total_salary
FROM salary s
    JOIN employee e ON e.id = s.employee_id
    JOIN salary_details sd ON s.id = sd.salary_id
    JOIN salary_component sc ON sd.component_id = sc.id
GROUP BY s.employee_id, e.first_name, e.last_name
ORDER BY total_salary DESC
LIMIT 1;

--4.2 Get List salary of employee
SELECT concat( e.first_name, ' ', e.last_name ) as full_name, s.employee_id, sum(
        CASE
            WHEN sc.component_name = 'Deduction' THEN - sd.amount
            ELSE sd.amount
        END
    ) as total_salary
FROM salary s
    JOIN employee e ON e.id = s.employee_id
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
GROUP BY s.employee_id, e.first_name, e.last_name;

--4.3 Salary component wise Min & Max Amount
SELECT * FROM salary_component;

SELECT sc.component_name, MIN(sd.amount), MAX(sd.amount)
FROM salary_component sc
    JOIN salary_details sd ON sd.component_id = sc.id
GROUP BY sc.component_name;

--5.1 Total salary amount per employee (sum of all salaries)
SELECT CONCAT( e.first_name, ' ', e.last_name ) AS full_name, s.employee_id, SUM(
        CASE
            WHEN sc.component_name = 'Deduction' THEN - sd.amount
            ELSE sd.amount
        END
    ) AS total_salary
FROM employee e
    JOIN salary s ON e.id = s.employee_id
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
GROUP BY s.employee_id, e.first_name, e.last_name;

--5.2 Employees who have not received any salary yet
SELECT CONCAT( e.first_name, ' ', e.last_name ) AS full_name, e.id AS employee_id
FROM employee e
    LEFT JOIN salary s ON e.id = s.employee_id
WHERE s.employee_id IS NULL;

SELECT * FROM employee;

--5.3 Average salary per company
SELECT c.company_name, AVG(employee_salary.total_salary) as Avg_salary
FROM company c
    JOIN employee e ON e.company_id = c.id
    JOIN salary s ON s.employee_id = e.id
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
    JOIN (
        SELECT s.employee_id, sum(
                CASE
                    WHEN sc.component_name = 'Deduction' THEN - sd.amount
                    ELSE sd.amount
                END
            ) as total_salary
        FROM salary s
            JOIN salary_details sd ON sd.salary_id = s.id
            JOIN salary_component sc ON sc.id = sd.component_id
        GROUP BY employee_id
    ) employee_salary ON employee_salary.employee_id = e.id
GROUP BY c.company_name;
--5.4 Top 3 highest paid employees (latest salary)
SELECT CONCAT( e.first_name, ' ', e.last_name ) AS full_name, SUM(
        CASE
            WHEN sc.component_name = 'Deduction' THEN - sd.amount
            ELSE sd.amount
        END
    ) AS total_salary
FROM salary s
    JOIN employee e ON e.id = s.employee_id
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
WHERE s.id IN ( SELECT MAX(id) FROM salary
        GROUP BY employee_id )
GROUP BY e.id, e.first_name, e.last_name
ORDER BY total_salary DESC
LIMIT 3;

--5.5 Salary range (max - min) for each salary component
SELECT sc.component_name, MAX(sd.amount) - MIN(sd.amount) AS salary_range
FROM salary_details sd
    JOIN salary_component sc ON sc.id = sd.component_id
GROUP BY sc.component_name;

--5.6 Employees hired in last 6 months with their salary details
SELECT e.id, concat( e.first_name, ' ', e.last_name ) as full_name, sum(
        CASE
            WHEN sc.component_name = 'Deduction' THEN - sd.amount
            ELSE sd.amount
        END
    ) as total_salary
from employee e
    JOIN salary s ON s.employee_id = e.id
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
WHERE e.join_date >= CURRENT_DATE - INTERVAL '6 Months'
GROUP BY
    e.id, e.first_name, e.last_name;

SELECT * FROM employee;
--5.7 Companies with no employees
SELECT c.id, c.company_name
FROM company c
    LEFT JOIN employee e ON e.company_id = e.id
WHERE e.id IS NULL;
--5.8 Full salary breakdown for a specific employee (parameterized)
SELECT s.employee_id, sc.component_name, sd.amount
FROM salary s
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
WHERE s.employee_id =:employee_id;

--5.9 Year-wise salary count and total amount
SELECT EXTRACT( YEAR FROM s.salary_month ) AS year,
    COUNT(DISTINCT s.id) AS salary_count,
    SUM(
        CASE
            WHEN sc.component_name = 'Deduction' THEN - sd.amount
            ELSE sd.amount
        END
    ) AS total_amount
FROM salary s
    JOIN salary_details sd ON sd.salary_id = s.id
    JOIN salary_component sc ON sc.id = sd.component_id
GROUP BY year
ORDER BY year;
--5.10 Employees earning more than average salary across all
WITH employee_salary as (
    SELECT s.employee_id, sum( CASE
                    WHEN sc.component_name = 'Deduction' THEN - sd.amount
                    ELSE sd.amount
                END
            ) as total_salary FROM salary s
            JOIN salary_details sd ON sd.salary_id = s.id
            JOIN salary_component sc ON sc.id = sd.component_id
        GROUP BY
            s.employee_id )
SELECT e.id, concat( e.first_name, ' ', e.last_name) as full_name, es.total_salary
FROM employee_salary es
JOIN employee e ON e.id = es.employee_id
WHERE es.total_salary > ( 
        SELECT avg(total_salary)
        from employee_salary );