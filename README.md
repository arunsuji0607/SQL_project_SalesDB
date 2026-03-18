# SQL_project_SalesDB
# Sales Management System (SQL Project)

## 📌 Introduction
This project is a **Sales Management System** built using SQL.  
It focuses on organizing and analyzing sales data such as customers, products, orders, and salespersons.  
The aim is to demonstrate how relational databases can be used to manage business transactions efficiently.

---

## 🎯 Objectives
- Build a relational database for sales management.  
- Store customer, product, order, and salesperson information.  
- Write SQL queries from basic to advanced level.  
- Analyze data using filtering, grouping, and joins.  
- Demonstrate real-world database management using SQL.

---

## 🏗 Database Schema
The database consists of **five tables**:

1. **Customers** – Customer details  
2. **Products** – Items being sold  
3. **Salespersons** – Employees handling sales  
4. **SalesOrders** – Orders placed by customers  
5. **OrderDetails** – Line items per order  

**Relationships:**
- Customers ↔ SalesOrders  
- SalesOrders ↔ OrderDetails ↔ Products  
- SalesOrders ↔ Salespersons  

---

## 📂 Dataset Information
- **Customers**: ~100 records  
- **Products**: ~50 records  
- **Salespersons**: ~20 records  
- **SalesOrders**: ~300 records  
- **OrderDetails**: ~130 records  
- **Total Rows ≈ 600**

---

## 💻 Example Queries

### Simple Queries
```sql
-- Retrieve all customers
SELECT * FROM Customers;

-- Filter products by category
SELECT * FROM Products WHERE Category = 'Electronics';
