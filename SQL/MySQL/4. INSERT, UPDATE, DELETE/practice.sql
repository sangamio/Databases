

mysql> use nit;
Database changed


mysql> create table product(id smallint,pname varchar(20),qty int,
    -> price decimal(10,2),mfg_date date);
Query OK, 0 rows affected (0.04 sec)

mysql> desc product;
+----------+---------------+------+-----+---------+-------+
| Field    | Type          | Null | Key | Default | Extra |
+----------+---------------+------+-----+---------+-------+
| id       | smallint      | YES  |     | NULL    |       |
| pname    | varchar(20)   | YES  |     | NULL    |       |
| qty      | int           | YES  |     | NULL    |       |
| price    | decimal(10,2) | YES  |     | NULL    |       |
| mfg_date | date          | YES  |     | NULL    |       |
+----------+---------------+------+-----+---------+-------+
5 rows in set (0.01 sec)

mysql> insert into product values(1,'mouse',5,100,'2026-12-10');
Query OK, 1 row affected (0.03 sec)

mysql> select * from product;
+------+-------+------+--------+------------+
| id   | pname | qty  | price  | mfg_date   |
+------+-------+------+--------+------------+
|    1 | mouse |    5 | 100.00 | 2026-12-10 |
+------+-------+------+--------+------------+
1 row in set (0.01 sec)



mysql> insert into product values(2,'keyboard',6,2500.50,'2026-12-10');
Query OK, 1 row affected (0.01 sec)

mysql> select * from product;
+------+----------+------+---------+------------+
| id   | pname    | qty  | price   | mfg_date   |
+------+----------+------+---------+------------+
|    1 | mouse    |    5 |  100.00 | 2026-12-10 |
|    2 | keyboard |    6 | 2500.50 | 2026-12-10 |
+------+----------+------+---------+------------+
2 rows in set (0.00 sec)


mysql> create table  person1(name varchar(20),age tinyint,
    -> gender enum ('m','f'),
    -> city varchar(15));
Query OK, 0 rows affected (0.04 sec)

mysql> desc person1;
+--------+---------------+------+-----+---------+-------+
| Field  | Type          | Null | Key | Default | Extra |
+--------+---------------+------+-----+---------+-------+
| name   | varchar(20)   | YES  |     | NULL    |       |
| age    | tinyint       | YES  |     | NULL    |       |
| gender | enum('m','f') | YES  |     | NULL    |       |
| city   | varchar(15)   | YES  |     | NULL    |       |
+--------+---------------+------+-----+---------+-------+
4 rows in set (0.05 sec)



mysql> insert into person1(name,age,gender) values('sangam',50,'m');
Query OK, 1 row affected (0.02 sec)

mysql> select * from person1;
+--------+------+--------+------+
| name   | age  | gender | city |
+--------+------+--------+------+
| sangam |   50 | m      | NULL |
+--------+------+--------+------+
1 row in set (0.00 sec)



mysql> insert into person1(name,age) values('sangam',50);
Query OK, 1 row affected (0.01 sec)

mysql> select * from person1;
+--------+------+--------+------+
| name   | age  | gender | city |
+--------+------+--------+------+
| sangam |   50 | m      | NULL |
| sangam |   50 | NULL   | NULL |
+--------+------+--------+------+
2 rows in set (0.01 sec)



mysql> insert into person1(name,city) values('sangam','hyd'),('raj','pune'),('krishna','chennai');
Query OK, 3 rows affected (0.01 sec)
Records: 3  Duplicates: 0  Warnings: 0


mysql> select * from person1;
+---------+------+--------+---------+
| name    | age  | gender | city    |
+---------+------+--------+---------+
| sangam  |   50 | m      | NULL    |
| sangam  |   50 | NULL   | NULL    |
| sangam  | NULL | NULL   | hyd     |
| raj     | NULL | NULL   | pune    |
| krishna | NULL | NULL   | chennai |
+---------+------+--------+---------+
5 rows in set (0.00 sec)



mysql> insert into t1 values(1),(2),(3),(4),(5);
Query OK, 5 rows affected (0.01 sec)
Records: 5  Duplicates: 0  Warnings: 0

mysql> select * from t1;
+------+
| col1 |
+------+
|    1 |
|    2 |
|    3 |
|    4 |
|    5 |
+------+
5 rows in set (0.00 sec)


mysql> show tables;
+---------------+
| Tables_in_nit |
+---------------+
| account       |
| person        |
| person1       |
| product       |
| student       |
| t1            |
| table1        |
| table2        |
| table3        |
| table4        |
+---------------+