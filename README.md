# 🏥 Hospital Management System (HMS)

A **Hospital Management System** database project developed as part of our **Database Management Systems (DBMS) course final project**.

The project focuses on designing and implementing a relational database using **MySQL** to manage different hospital operations, including patient records, doctors, appointments, admissions, pharmacy inventory, laboratory tests, surgeries, billing, and hospital staff.

The database is designed using an Entity Relationship Diagram (ERD) and implemented through SQL scripts with primary keys, foreign keys, constraints, and relationships to maintain data integrity.

---

## 📌 Project Overview

The Hospital Management System provides a centralized database structure for managing hospital-related information.

The database covers the following major areas:

- **Patient Management:** Patient registration and personal information.
- **Doctor Management:** Doctor records, specializations, and schedules.
- **Appointment Management:** Patient appointments, diagnoses, and appointment statuses.
- **Department Management:** Hospital departments and their associated resources.
- **Pharmacy Management:** Medicine records, suppliers, stock quantities, and expiry dates.
- **Staff Management:** Administration, receptionists, nurses, and accounts personnel.
- **Ward & Room Management:** Hospital wards, rooms, and their availability.
- **Laboratory Management:** Laboratory tests, costs, and results.
- **Surgery Management:** Surgery records, assigned doctors, rooms, and costs.
- **Admission Management:** Patient admission and discharge records.
- **Billing Management:** Patient bills, total amounts, and payment statuses.

## 🗂️ Database Design

The database consists of **20 relational tables**, connected through primary and foreign key relationships.

### Entity Relationship Diagram (ERD)

The following ERD represents the overall database structure and relationships between the entities.

![Hospital Management System ERD](ERD.png)

## 📊 Database Tables

The database contains the following 20 tables:

| # | Table Name | Description |
|---|---|---|
| 1 | ADMIN | Stores administrator information. |
| 2 | SUPPLIER | Stores medicine supplier details. |
| 3 | RECEPTION | Stores reception staff information. |
| 4 | ACCOUNTS | Stores accounts department personnel. |
| 5 | DEPARTMENT | Stores hospital department information. |
| 6 | DOCTOR | Stores doctor details and specializations. |
| 7 | DOCTOR_SCHEDULE | Maintains doctors' working schedules. |
| 8 | WARD | Stores hospital ward information. |
| 9 | ROOM | Maintains room details and availability status. |
| 10 | NURSE | Stores nurse information and assigned wards. |
| 11 | EQUIPMENT | Maintains hospital equipment records. |
| 12 | PHARMACY | Stores pharmacy information. |
| 13 | MEDICINE | Maintains medicine inventory and supplier information. |
| 14 | PATIENT | Stores patient personal information. |
| 15 | APPOINTMENT | Maintains patient appointments and diagnoses. |
| 16 | PRESCRIPTION | Stores prescribed medicines, dosage, and duration. |
| 17 | LAB_TEST | Maintains laboratory test records and results. |
| 18 | SURGERY | Stores surgery information and related details. |
| 19 | ADMISSION | Maintains patient admission and discharge records. |
| 20 | BILL | Stores patient billing and payment information. |

## 🛠️ Technologies Used

- **Database:** MySQL 8+
- **Query Language:** SQL
- **Database Design:** Entity Relationship Diagram (ERD)
- **Version Control:** Git & GitHub

## ⚙️ Database Setup

Follow these steps to create the database locally.

### 1. Clone the repository

```bash
git clone <repository-url>
```

### 2. Navigate to the project directory

```bash
cd <repository-folder>
```

### 3. Open MySQL

You can use MySQL Workbench, MySQL Command Line Client, or another compatible SQL environment.

### 4. Execute the SQL schema

Run the following command:

```bash
mysql -u root -p < hospital_schema.sql
```

Alternatively, open `hospital_schema.sql` in MySQL Workbench and execute the script.

### 5. Verify database creation

```sql
USE hospital_db;

SHOW TABLES;
```

You should see all 20 tables created successfully.

**Note:** The current schema starts with `DROP DATABASE IF EXISTS hospital_db`. Running it again will delete the existing database and recreate it. Make sure to back up any data before re-executing the script.

## 🔑 Database Features

The database implementation includes:

- Primary keys for uniquely identifying records.
- Foreign keys for maintaining relationships between tables.
- AUTO_INCREMENT identifiers.
- UNIQUE constraints to prevent duplicate records where required.
- CHECK constraints for validating specific values.
- DEFAULT values for selected attributes.
- ON UPDATE CASCADE and ON DELETE RESTRICT/CASCADE rules for referential integrity.

## 📁 Project Structure

```text
Hospital-Management-System/
│
├── hospital_schema.sql
├── ERD.png
├── README.md
│
├── data/
│   └── sample_data.sql
│
├── queries/
│   └── database_queries.sql
│
└── docs/
    └── project_documentation.md
```

*Note: This is the proposed project structure. Additional files and folders will be added as development progresses.*

## 🚧 Project Progress

This project is being developed collaboratively as part of our university DBMS course.

- [x] Database requirements and entity identification
- [x] Entity Relationship Diagram (ERD)
- [x] Relational database schema design
- [x] Creation of 20 database tables
- [x] Primary and foreign key implementation
- [ ] Insertion of sample records
- [ ] SQL queries and data retrieval
- [ ] JOIN operations and aggregate queries
- [ ] Advanced SQL operations
- [ ] Database testing and validation
- [ ] Final project documentation

## 👥 Team Members

This project is being developed collaboratively by:

- **Isaac Naveed** 
- **Daim Qayyum**
- **Ibrahim Khan**
- **Harris Pervaiz**

## 🎓 Academic Information

**Project:** Hospital Management System  
**Course:** Database Management Systems (DBMS)  
**Project Type:** University Final Project  
**Database:** Microsoft SQL Server

---

⭐ If you find this project interesting, feel free to explore the repository and its development.

**Developed with teamwork and SQL!**
