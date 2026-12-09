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
