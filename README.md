# Library Management Advanced SQL

Advanced SQL and PL/SQL project developed for a library and mobile library management system.

## Project Overview

This project extends a previously designed relational database by implementing advanced database functionality using SQL and PL/SQL.

The objective was to automate business processes, enforce data integrity rules and provide efficient access to information through views, stored procedures, triggers and packages.

The system manages libraries, mobile libraries (Bibliobuses), users, books, loans, reservations and historical records.

---

## Main Features

### Database Management

* Relational database implementation
* Data loading scripts
* Referential integrity enforcement
* Business rule validation

### Advanced SQL

* Complex analytical queries
* Reporting queries
* User information views
* Loan tracking views
* Reservation management views

### PL/SQL Programming

* Stored Procedures
* Database Triggers
* Packages
* Exception Handling
* Automated Validation Logic

---

## Technologies Used

* SQL
* PL/SQL
* Oracle Database

---

## Repository Structure

```text
library-management-advanced-sql/

├── schema/
├── views/
├── queries/
├── triggers/
├── procedures/
├── packages/
├── test_data/
└── docs/
```

---

## Implemented Components

### Views

Several views were created to simplify information access and improve query readability:

* User Profile View
* User Loans View
* User Reservations View

### Stored Procedures

Business operations were encapsulated into reusable procedures:

* Loan creation
* Reservation creation
* Book return processing

### Triggers

Triggers were implemented to automate actions and maintain data consistency:

* Copy deregistration validation
* Historical records management
* Reading activity tracking

### Package

A PL/SQL package centralizes business logic and provides a structured API for interacting with the system.

---

## Testing

Custom test datasets were created to validate:

* Queries
* Views
* Procedures
* Triggers

These datasets are included in the repository under the `test_data` directory.
