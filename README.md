# DataDigger_SQL_1


## Objective
"Data Digger" is a practical SQL project that provides hands-on experience in managing a MySQL database using CRUD operations, clauses, operators, aggregate functions, primary keys, and foreign keys. Students will design and manipulate a structured relational database for an E-Commerce Store.

## Tables
1. **Customers** - CustomerID (PK), Name, Email, Address
2. **Orders** - OrderID (PK), CustomerID (FK), OrderDate, TotalAmount
3. **Products** - ProductID (PK), ProductName, Price, Stock
4. **OrderDetails** - OrderDetailID (PK), OrderID (FK), ProductID (FK), Quantity, SubTotal

## How to Run
1. Open MySQL Workbench / phpMyAdmin / MySQL Command Line
2. Run `data_digger.sql` file step by step (or whole file)
3. Check output after each SELECT / UPDATE / DELETE

## Assumptions
- Database name: `DataDigger`
- All IDs are AUTO_INCREMENT Primary Keys
- Orders.CustomerID -> Customers.CustomerID (Foreign Key)
- OrderDetails.OrderID -> Orders.OrderID (Foreign Key)
- OrderDetails.ProductID -> Products.ProductID (Foreign Key)
- Order dates use CURDATE() so "last 30 days" query works any time
- Prices are in Rupees (Rs.)
- Sample data is dummy data for learning purpose

## Files
- `data_digger.sql` - Complete SQL code for all 4 tables and all queries
- `README.md` - Project documentation

## Concepts Covered
- CREATE DATABASE / CREATE TABLE
- INSERT, SELECT, UPDATE, DELETE (CRUD)
- WHERE, BETWEEN, ORDER BY, LIMIT
- GROUP BY
- MAX(), MIN(), AVG(), SUM(), COUNT()
- PRIMARY KEY, FOREIGN KEY
- JOIN (bonus query)
