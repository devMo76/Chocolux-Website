# ChocoLuxe - Premium Chocolate E-Commerce Platform

ChocoLuxe is a full-stack e-commerce web application for a premium chocolate store. It features a customer-facing storefront with product browsing, cart management, checkout, order tracking, and reviews, as well as a staff/admin panel for product management, order management, and sales analytics.

## Technologies Used

### Backend

| Technology | Version | Purpose |
|---|---|---|
| **Java** | 8 | Core programming language |
| **Spring MVC** | 5.3.36 | Web framework providing the MVC architecture, request routing, and dependency injection |
| **Spring JDBC** | 5.3.36 | Database access layer using `JdbcTemplate` for executing SQL queries |
| **Javax Servlet API** | 4.0.1 | Servlet specification for handling HTTP requests and responses |
| **jBCrypt** | 0.4 | Password hashing library used for secure authentication |
| **MySQL Connector/J** | 8.0.33 | JDBC driver for connecting to the MySQL database |

### Frontend

| Technology | Purpose |
|---|---|
| **JSP (JavaServer Pages)** | Server-side view rendering with embedded Java code |
| **JSTL 1.2** | JSP Standard Tag Library for cleaner template logic (loops, conditionals, formatting) |
| **HTML5** | Page structure and semantic markup |
| **CSS3** | Styling, responsive grid layouts, and UI theming |
| **JavaScript (Vanilla)** | Client-side form validation, tab navigation, and dynamic DOM manipulation |

### Database

| Technology | Version | Purpose |
|---|---|---|
| **MySQL** | 8.0+ | Relational database storing customers, staff, products, orders, order items, reviews, and payments |

The schema consists of 7 tables with foreign key relationships, indexing, and check constraints.

### Build & Deployment

| Technology | Version | Purpose |
|---|---|---|
| **Apache Maven** | 3.x | Build automation, dependency management, and WAR packaging |
| **Apache Tomcat** | 9.x | Servlet container / application server for deploying the WAR file |
| **Maven Compiler Plugin** | 3.11.0 | Compiles Java source code targeting Java 8 |
| **Maven WAR Plugin** | 3.3.2 | Packages the application as a `.war` archive for deployment |

### Testing

| Technology | Version | Purpose |
|---|---|---|
| **JUnit** | 4.13.2 | Unit testing framework |

## Project Structure

```
ChocoLuxeProject/
├── pom.xml                          # Maven build configuration
├── DATABASE_SCHEMA.sql              # Full database schema with sample data
├── src/main/java/com/chocoluxe/
│   ├── config/                      # Database configuration (DataSource bean)
│   ├── controller/                  # Spring MVC controllers (Auth, Cart, Checkout, Product, Order, Review, Admin)
│   ├── dao/                         # Data Access Objects (interfaces + JDBC implementations)
│   ├── filter/                      # Servlet filters for customer and staff authentication
│   ├── model/                       # Domain models (Customer, Staff, Product, Order, OrderItem, Payment, Review)
│   └── service/                     # Service layer (business logic)
├── src/main/webapp/
│   ├── resources/images/            # Product images
│   └── WEB-INF/
│       ├── web.xml                  # Servlet and filter configuration
│       ├── spring-servlet.xml       # Spring MVC context configuration
│       └── views/                   # JSP view templates
└── target/                          # Compiled output and WAR file
```

## Key Features

- **Customer Authentication** — Registration and login with BCrypt-hashed passwords
- **Staff Authentication** — Separate login flow for staff and admin users with role-based access
- **Product Catalogue** — Browse and search chocolate products with images and descriptions
- **Shopping Cart** — Session-based cart with add/remove/update functionality
- **Checkout & Payment** — Order placement with payment processing (card/cash)
- **Order Tracking** — Customers can view order status (Placed, Paid, Shipped, Delivered, Cancelled)
- **Product Reviews** — Customers can rate and review purchased products
- **Admin Product Management** — CRUD operations on the product inventory
- **Admin Order Management** — View and update order statuses
- **Sales Analytics & Reports** — Transaction history and sales reporting dashboard
- **Route Protection** — Servlet filters enforce authentication on protected pages

## Getting Started

### Prerequisites

- Java 8+
- Apache Tomcat 9
- MySQL 8.0+
- Apache Maven 3.x

### Setup

1. **Create the database** — Run `DATABASE_SCHEMA.sql` against your MySQL instance to create the `chocoluxe_db` database, tables, and sample data.

2. **Configure the database connection** — Edit `src/main/java/com/chocoluxe/config/DatabaseConfig.java` and update the username and password to match your MySQL installation.

3. **Build the project:**
   ```bash
   mvn clean package
   ```

4. **Deploy** — Copy `target/ChocoLuxeProject.war` to your Tomcat `webapps/` directory, or deploy it through the Tomcat Manager.

5. **Access the application** — Open `http://localhost:8080/ChocoLuxeProject/` in your browser.

### Sample Accounts

| Role | Email | Password |
|---|---|---|
| Admin | admin@chocoluxe.com | admin123 |
| Staff | staff@chocoluxe.com | admin123 |
| Customer | customer@test.com | customer123 |
