
# Data Types

1.	Numeric Data types 
2.  Date and Time Data types
3.  Character/String Date types                      




### --- Numeric Data types 

a.	Integer data types

b.	Decimal/float data types



--- Integer Data Types

| Data Type | Size | Range / Description |
| --- | --- | --- |
| `TINYINT` | 1 Byte | Small integer (Range: `-128` to `+127`) |
| `SMALLINT` | 2 Bytes | Range: `-32,768` to `+32,767` |
| `MEDIUMINT` | 3 Bytes | Medium-sized integer |
| `INT` / `INTEGER` | 4 Bytes | Standard integer |
| `BIGINT` | 8 Bytes | Large integer |

--- Decimal / Float Data Types

| Data type | Size |
| --- | --- |
| `Float` | 4 bytes |
| `Double` | 8 bytes |
| `Decimal(M,P)` | `Decimal(8,2)` |


## --- Character/String Date types   

| Data Type | Description |
| --- | --- |
| `CHAR` / `CHAR(size)` | Fixed-length . `size` represents the number of characters held by the column (Range: `0` to `255`). |
| `VARCHAR` / `VARCHAR(size)` | Variable-length . `size` represents the maximum number of characters held by the column (Range: `0` to `65,535`). |
| `LONGTEXT` | Maximum size up to `4 GB` of text characters. |


## --- Date and Time Data types

| Data Type | Description |
| --- | --- |
| `DATE` | Allocates memory for date. Represented in `'YYYY-MM-DD'`. |
| `TIME` | Allocates memory for time. Represented in `'HH:MM:SS'`. |
| `DATETIME` | Allocates memory for date and time in `'YYYY-MM-DD HH:MM:SS'`. |
| `YEAR` | Allocates memory for year. Allows a 4-digit year. |

## --- BOOLEAN/BOOL

It data type uses i.e. TINYINT for Store  Boolean values (TRUE/FALSE).


## --- ENUM Data type

It represent more than one value.


## --- Set Data type

define- set of value.


## --- Blob (binary large objects)

It store images,audio, video. A table is created one column. 

## --- Clob (character large objects)

It store documents or text files.


