mysql> create table table1(col1 tinyint,
    -> col2 smallint, col3 mediumint,col4 int, col5 bigint);
Query OK, 0 rows affected (0.10 sec)

mysql> show tables;
+---------------+
| Tables_in_nit |
+---------------+
| table1        |
+---------------+
1 row in set (0.02 sec)

mysql> describe table1;
+-------+-----------+------+-----+---------+-------+
| Field | Type      | Null | Key | Default | Extra |
+-------+-----------+------+-----+---------+-------+
| col1  | tinyint   | YES  |     | NULL    |       |
| col2  | smallint  | YES  |     | NULL    |       |
| col3  | mediumint | YES  |     | NULL    |       |
| col4  | int       | YES  |     | NULL    |       |
| col5  | bigint    | YES  |     | NULL    |       |
+-------+-----------+------+-----+---------+-------+
5 rows in set (0.01 sec)


mysql> create table table2(col1 float, col2 double, col3 decimal(6,2));


mysql> desc table2;
+-------+--------------+------+-----+---------+-------+
| Field | Type         | Null | Key | Default | Extra |
+-------+--------------+------+-----+---------+-------+
| col1  | float        | YES  |     | NULL    |       |
| col2  | double       | YES  |     | NULL    |       |
| col3  | decimal(6,2) | YES  |     | NULL    |       |
+-------+--------------+------+-----+---------+-------+



mysql> create table table3(col1 char(10),col2 char, col3 varchar(20),col4 varchar(50));
Query OK, 0 rows affected (0.04 sec)

mysql> desc table3;
+-------+-------------+------+-----+---------+-------+
| Field | Type        | Null | Key | Default | Extra |
+-------+-------------+------+-----+---------+-------+
| col1  | char(10)    | YES  |     | NULL    |       |
| col2  | char(1)     | YES  |     | NULL    |       |
| col3  | varchar(20) | YES  |     | NULL    |       |
| col4  | varchar(50) | YES  |     | NULL    |       |
+-------+-------------+------+-----+---------+-------+
4 rows in set (0.00 sec)



mysql> create table table4(col1 boolean);
Query OK, 0 rows affected (0.03 sec)

mysql> desc table4;
+-------+------------+------+-----+---------+-------+
| Field | Type       | Null | Key | Default | Extra |
+-------+------------+------+-----+---------+-------+
| col1  | tinyint(1) | YES  |     | NULL    |       |
+-------+------------+------+-----+---------+-------+
1 row in set (0.00 sec)



mysql> create table person(gender enum('M','F'));
Query OK, 0 rows affected (0.03 sec)

mysql> describe person;
+--------+---------------+------+-----+---------+-------+
| Field  | Type          | Null | Key | Default | Extra |
+--------+---------------+------+-----+---------+-------+
| gender | enum('M','F') | YES  |     | NULL    |       |
+--------+---------------+------+-----+---------+-------+
1 row in set (0.01 sec)

mysql> create table account(acctype enum('saving','current'));


mysql> desc account;
+---------+--------------------------+------+-----+---------+-------+
| Field   | Type                     | Null | Key | Default | Extra |
+---------+--------------------------+------+-----+---------+-------+
| acctype | enum('saving','current') | YES  |     | NULL    |       |
+---------+--------------------------+------+-----+---------+-------+


mysql> create table student(course set('java','.net','python'));
Query OK, 0 rows affected (0.08 sec)

mysql> desc student;
+--------+-----------------------------+------+-----+---------+-------+
| Field  | Type                        | Null | Key | Default | Extra |
+--------+-----------------------------+------+-----+---------+-------+
| course | set('java','.net','python') | YES  |     | NULL    |       |
+--------+-----------------------------+------+-----+---------+-------+
1 row in set (0.03 sec)


mysql> show tables;
+---------------+
| Tables_in_nit |
+---------------+
| account       |
| person        |
| student       |
| table1        |
| table2        |
| table3        |
| table4        |
+---------------+
8 rows in set (0.04 sec)