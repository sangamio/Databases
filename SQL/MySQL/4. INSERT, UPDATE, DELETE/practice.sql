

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