
mysql> create database project_sdm;
ERROR 1007 (HY000): Can't create database 'project_sdm'; database exists
mysql> use project_sdm;
Database changed
mysql> create table data karyawan (
    -> employee_id PRIMARY KEY,
    -> age INT,
    -> departement VARCHAR(50),
    -> monthly_income INT,
    -> attrition VARCHAR(5));
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'karyawan (
employee_id PRIMARY KEY,
age INT,
departement VARCHAR(50),
monthly_in' at line 1
mysql> create table data_karyawan
    -> (
    ->     employee_id INT PRIMARY KEY,
    -> age INT,
    -> departement VARCHAR(100),
    -> monthly_income INT,
    -> attrition VARCHAR(100),
    -> );
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ')' at line 8
mysql> CREATE TABLE data_karyawan (
    ->     employee_id INT PRIMARY KEY,
    ->     age INT,
    ->     department VARCHAR(50),
    ->     monthly_income INT,
    ->     attrition VARCHAR(5)
    -> );
Query OK, 0 rows affected (0.29 sec)

mysql> INSERT INTO data_karyawan (employee_id, age, department, monthly_income, attrition) VALUES,
    -> (1, 35, 'sales', 8500000, 'no'),
    -> (2, 28, 'HR', 6000000, 'yes');
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ',
(1, 35, 'sales', 8500000, 'no'),
(2, 28, 'HR', 6000000, 'yes')' at line 1
mysql> INSERT INTO data_karyawan (employee_id, age, department, monthly_income, attrition) VALUES
    -> (1, 35, 'Sales', 8500000, 'No'),
    -> (2, 28, 'HR', 6000000, 'Yes');
Query OK, 2 rows affected (0.08 sec)
Records: 2  Duplicates: 0  Warnings: 0

mysql> select * from data_karyawan;
+-------------+------+------------+----------------+-----------+
| employee_id | age  | department | monthly_income | attrition |
+-------------+------+------------+----------------+-----------+
|           1 |   35 | Sales      |        8500000 | No        |
|           2 |   28 | HR         |        6000000 | Yes       |
+-------------+------+------------+----------------+-----------+
2 rows in set (0.02 sec)

mysql> SELECT * FROM data_karyawan
    -> WHERE attrition = 'Yes';
+-------------+------+------------+----------------+-----------+
| employee_id | age  | department | monthly_income | attrition |
+-------------+------+------------+----------------+-----------+
|           2 |   28 | HR         |        6000000 | Yes       |
+-------------+------+------------+----------------+-----------+
1 row in set (0.06 sec)

mysql> SELECT * FROM data_karyawan
    -> WHERE monthly_income > 7000000;
+-------------+------+------------+----------------+-----------+
| employee_id | age  | department | monthly_income | attrition |
+-------------+------+------------+----------------+-----------+
|           1 |   35 | Sales      |        8500000 | No        |
+-------------+------+------------+----------------+-----------+
1 row in set (0.04 sec)

mysql> SELECT employee_id, department FROM data_karyawan
    -> WHERE age > 30;
+-------------+------------+
| employee_id | department |
+-------------+------------+
|           1 | Sales      |
+-------------+------------+
1 row in set (0.00 sec)

mysql> select * from data_karyawan
    -> where age > 30;
+-------------+------+------------+----------------+-----------+
| employee_id | age  | department | monthly_income | attrition |
+-------------+------+------------+----------------+-----------+
|           1 |   35 | Sales      |        8500000 | No        |
+-------------+------+------------+----------------+-----------+
1 row in set (0.10 sec)

mysql> select employee_id, monthly income * from data_karyawab
    -> ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '* from data_karyawab' at line 1
mysql> select employee_id, monthly_income * from data_karyawan
    -> where department = 'HR';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'from data_karyawan
where department = 'HR'' at line 1
mysql> select * employee_id, monthly_income from data karyawan
    -> where department = 'HR';
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'employee_id, monthly_income from data karyawan
where department = 'HR'' at line 1
mysql> SELECT employee_id, monthly_income FROM data_karyawan
    -> WHERE department = 'HR';
+-------------+----------------+
| employee_id | monthly_income |
+-------------+----------------+
|           2 |        6000000 |
+-------------+----------------+
1 row in set (0.17 sec)

mysql> select * from data karyawan
    -> SUM(nama_kolom);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'SUM(nama_kolom)' at line 2
mysql> select from karyawan
    -> sum(nama_kolom);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'from karyawan
sum(nama_kolom)' at line 1
mysql> select * from data_karyawan
    -> SUM(nama_kolom);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'SUM(nama_kolom)' at line 2
mysql> select * from data_karyawan
    -> SUM(monthly_income);
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'SUM(monthly_income)' at line 2
mysql> SELECT SUM(monthly_income) FROM data_karyawan;
+---------------------+
| SUM(monthly_income) |
+---------------------+
|            14500000 |
+---------------------+
1 row in set (0.15 sec)

mysql> select department, sum(monthly_income)
    -> from data_karyawan
    -> group by department;
+------------+---------------------+
| department | sum(monthly_income) |
+------------+---------------------+
| Sales      |             8500000 |
| HR         |             6000000 |
+------------+---------------------+
2 rows in set (0.07 sec)

mysql> select department, sum(monthly_income)
    -> from data_karyawan
    -> group by department
    -> order by sum(monthly_income) desc;
+------------+---------------------+
| department | sum(monthly_income) |
+------------+---------------------+
| Sales      |             8500000 |
| HR         |             6000000 |
+------------+---------------------+
2 rows in set (0.01 sec)

mysql> update data_karyawan
    -> set monthly_income = 7500000
    -> where emploee_id = 2;
ERROR 1054 (42S22): Unknown column 'emploee_id' in 'where clause'
mysql> UPDATE data_karyawan
    -> SET monthly_income = 7500000
    -> WHERE employee_id = 2;
Query OK, 1 row affected (0.09 sec)
Rows matched: 1  Changed: 1  Warnings: 0

mysql> SELECT * FROM data_karyawan;
+-------------+------+------------+----------------+-----------+
| employee_id | age  | department | monthly_income | attrition |
+-------------+------+------------+----------------+-----------+
|           1 |   35 | Sales      |        8500000 | No        |
|           2 |   28 | HR         |        7500000 | Yes       |
+-------------+------+------------+----------------+-----------+
2 rows in set (0.05 sec)

mysql> delete data_karyawan
    -> where employee_id = 2;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'where employee_id = 2' at line 2
mysql> delete from data_karyawan
    -> where employee_id = 2;
Query OK, 1 row affected (0.11 sec)

mysql> select * from data_karyawan;
+-------------+------+------------+----------------+-----------+
| employee_id | age  | department | monthly_income | attrition |
+-------------+------+------------+----------------+-----------+
|           1 |   35 | Sales      |        8500000 | No        |
+-------------+------+------------+----------------+-----------+
1 row in set (0.00 sec)
