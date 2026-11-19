# ChocoLuxe

ChocoLuxe is a Spring MVC e-commerce application for a premium chocolate store. It provides a customer storefront for discovering and ordering products and a separate staff/admin area for managing the catalogue, orders, and sales reporting.

## Features

### Customer side

- Account registration, sign-in, and profile management
- Product catalogue with product details and images
- Session-based shopping cart
- Checkout and payment recording
- Order history and status tracking
- Product ratings and reviews

### Admin side

- Separate staff authentication and protected routes
- Product and inventory management
- Order management and status updates
- Sales analytics and transaction reports

## Tech stack

- Java 8
- Spring MVC and Spring JDBC 5.3.36
- JSP, JSTL, HTML, CSS, and JavaScript
- MySQL with Connector/J 8.0.33
- BCrypt for password hashing
- Maven WAR packaging
- Apache Tomcat 9.0.71
- JUnit 4.13.2

## Prerequisites

- JDK 8
- Apache Maven 3.x
- Apache Tomcat 9.0.71 (the version declared by the project)
- MySQL 8.0 or a compatible MySQL server

## Setup

1. Clone the repository and enter the Maven project:

   ```bash
   cd ChocoLuxeProject
   ```

2. Create and import the database schema. The schema script creates `chocoluxe_db` and loads the included starter data:

   ```bash
   mysql -u <database-user> -p < DATABASE_SCHEMA.sql
   ```

3. Set the database environment variables before starting Tomcat. `DB_URL` and `DB_USER` have local-development defaults, but `DB_PASSWORD` is required.

   PowerShell:

   ```powershell
   $env:DB_URL = "jdbc:mysql://localhost:3306/chocoluxe_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true"
   $env:DB_USER = "<database-user>"
   $env:DB_PASSWORD = Read-Host "Database password"
   ```

   Bash:

   ```bash
   export DB_URL='jdbc:mysql://localhost:3306/chocoluxe_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true'
   export DB_USER='<database-user>'
   read -rsp 'Database password: ' DB_PASSWORD && export DB_PASSWORD
   ```

   Ensure these variables are also available to the process that launches Tomcat. Do not commit credentials or `.env` files.

4. Build the WAR from the `ChocoLuxeProject` directory:

   ```bash
   mvn clean package
   ```

5. Deploy `target/ChocoLuxeProject.war` to Tomcat's `webapps` directory, then start Tomcat.

6. Open `http://localhost:8080/ChocoLuxeProject/`.

## Screenshots

Screenshot placeholders:

- Customer catalogue: `docs/screenshots/01.png`
- Shopping cart and checkout: `docs/screenshots/02.png`
- Admin dashboard: `docs/screenshots/03.png`
- Product and order management: `docs/screenshots/04.png`

Add captured images at those paths and replace these placeholders with Markdown image links when they are available.
