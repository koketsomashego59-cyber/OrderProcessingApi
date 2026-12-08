## MySQL Database Setup

This project connects to a local MySQL instance (`localhost:3306`) using the `RetailDatabase` schema.

> **Note:** In `src/main/resources/application.properties`, Hibernate is configured with `createDatabaseIfNotExist=true` and `spring.jpa.hibernate.ddl-auto=update`, so Spring Boot can also create the database and table automatically on startup. If you prefer to set up the database manually in MySQL Workbench or the MySQL CLI, run the SQL commands below.

### 1. Create the Database and `Customers` Table

```sql
CREATE DATABASE IF NOT EXISTS RetailDatabase;
USE RetailDatabase;

CREATE TABLE IF NOT EXISTS Customers (
    OrderId INT AUTO_INCREMENT PRIMARY KEY,
    customerName VARCHAR(100) NOT NULL,
    product VARCHAR(100) NOT NULL,
    quantity INT NOT NULL
);
```

### 2. (Optional) Insert Sample Orders

```sql
USE RetailDatabase;

INSERT INTO Customers (customerName, product, quantity) VALUES
    ('Alice Mokoena', 'Laptop', 2),
    ('Thabo Ndlovu', 'Phone', 1),
    ('Lerato Molefe', 'Tablet', 3);
```

### 3. Verify the Data

```sql
USE RetailDatabase;

SELECT * FROM Customers;
```

### 4. Configure MySQL Credentials

Update `src/main/resources/application.properties` if your local MySQL username or password differs from the defaults:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/RetailDatabase?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=2005
```
