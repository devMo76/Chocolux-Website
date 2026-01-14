# Quick Start Code Templates
## Copy-Paste Ready Code for Phase 3 Implementation

---

## 1. Database Configuration (JDBC)

### `src/main/java/com/chocoluxe/config/DatabaseConfig.java`
```java
package com.chocoluxe.config;

import org.springframework.jdbc.datasource.DriverManagerDataSource;
import javax.sql.DataSource;

public class DatabaseConfig {
    
    public static DataSource getDataSource() {
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
        dataSource.setUrl("jdbc:mysql://localhost:3306/chocoluxe_db?useSSL=false&serverTimezone=UTC");
        dataSource.setUsername("root");
        dataSource.setPassword("your_password");
        return dataSource;
    }
}
```

---

## 2. Model Classes (Entities)

### `src/main/java/com/chocoluxe/model/Product.java`
```java
package com.chocoluxe.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

public class Product {
    private int id;
    private String name;
    private String description;
    private BigDecimal price;
    private int stockQty;
    private String imagePath;
    private boolean isActive;
    private LocalDateTime createdAt;
    
    // Constructors
    public Product() {}
    
    public Product(String name, String description, BigDecimal price, int stockQty, String imagePath) {
        this.name = name;
        this.description = description;
        this.price = price;
        this.stockQty = stockQty;
        this.imagePath = imagePath;
        this.isActive = true;
    }
    
    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }
    
    public int getStockQty() { return stockQty; }
    public void setStockQty(int stockQty) { this.stockQty = stockQty; }
    
    public String getImagePath() { return imagePath; }
    public void setImagePath(String imagePath) { this.imagePath = imagePath; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}
```

### `src/main/java/com/chocoluxe/model/Customer.java`
```java
package com.chocoluxe.model;

import java.time.LocalDateTime;

public class Customer {
    private int id;
    private String fullName;
    private String email;
    private String passwordHash;
    private String phone;
    private String address;
    private LocalDateTime createdAt;
    
    // Constructors, Getters, Setters (similar pattern as Product)
    public Customer() {}
    
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPasswordHash() { return passwordHash; }
    public void setPasswordHash(String passwordHash) { this.passwordHash = passwordHash; }
    
    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }
    
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}
```

---

## 3. DAO Layer (JDBC Implementation)

### `src/main/java/com/chocoluxe/dao/ProductDAO.java` (Interface)
```java
package com.chocoluxe.dao;

import com.chocoluxe.model.Product;
import java.util.List;

public interface ProductDAO {
    List<Product> getAllProducts();
    Product getProductById(int id);
    void createProduct(Product product);
    void updateProduct(Product product);
    void deleteProduct(int id);
    List<Product> getActiveProducts();
}
```

### `src/main/java/com/chocoluxe/dao/ProductDAOImpl.java`
```java
package com.chocoluxe.dao;

import com.chocoluxe.config.DatabaseConfig;
import com.chocoluxe.model.Product;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.sql.*;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Repository
public class ProductDAOImpl implements ProductDAO {
    
    private DataSource dataSource = DatabaseConfig.getDataSource();
    
    @Override
    public List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products";
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Product product = mapResultSetToProduct(rs);
                products.add(product);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return products;
    }
    
    @Override
    public Product getProductById(int id) {
        String sql = "SELECT * FROM products WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToProduct(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    @Override
    public void createProduct(Product product) {
        String sql = "INSERT INTO products (name, description, price, stock_qty, image_path, is_active) VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, product.getName());
            pstmt.setString(2, product.getDescription());
            pstmt.setBigDecimal(3, product.getPrice());
            pstmt.setInt(4, product.getStockQty());
            pstmt.setString(5, product.getImagePath());
            pstmt.setBoolean(6, product.isActive());
            
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    @Override
    public void updateProduct(Product product) {
        String sql = "UPDATE products SET name = ?, description = ?, price = ?, stock_qty = ?, image_path = ?, is_active = ? WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, product.getName());
            pstmt.setString(2, product.getDescription());
            pstmt.setBigDecimal(3, product.getPrice());
            pstmt.setInt(4, product.getStockQty());
            pstmt.setString(5, product.getImagePath());
            pstmt.setBoolean(6, product.isActive());
            pstmt.setInt(7, product.getId());
            
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    @Override
    public void deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    @Override
    public List<Product> getActiveProducts() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM products WHERE is_active = TRUE";
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                products.add(mapResultSetToProduct(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return products;
    }
    
    private Product mapResultSetToProduct(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setName(rs.getString("name"));
        product.setDescription(rs.getString("description"));
        product.setPrice(rs.getBigDecimal("price"));
        product.setStockQty(rs.getInt("stock_qty"));
        product.setImagePath(rs.getString("image_path"));
        product.setActive(rs.getBoolean("is_active"));
        Timestamp timestamp = rs.getTimestamp("created_at");
        if (timestamp != null) {
            product.setCreatedAt(timestamp.toLocalDateTime());
        }
        return product;
    }
}
```

---

## 4. Service Layer

### `src/main/java/com/chocoluxe/service/ProductService.java`
```java
package com.chocoluxe.service;

import com.chocoluxe.dao.ProductDAO;
import com.chocoluxe.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class ProductService {
    
    @Autowired
    private ProductDAO productDAO;
    
    public List<Product> getAllProducts() {
        return productDAO.getAllProducts();
    }
    
    public List<Product> getActiveProducts() {
        return productDAO.getActiveProducts();
    }
    
    public Product getProductById(int id) {
        return productDAO.getProductById(id);
    }
    
    public void createProduct(Product product) {
        productDAO.createProduct(product);
    }
    
    public void updateProduct(Product product) {
        productDAO.updateProduct(product);
    }
    
    public void deleteProduct(int id) {
        productDAO.deleteProduct(id);
    }
}
```

---

## 5. Controller Layer (Spring MVC)

### `src/main/java/com/chocoluxe/controller/ProductController.java`
```java
package com.chocoluxe.controller;

import com.chocoluxe.model.Product;
import com.chocoluxe.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class ProductController {
    
    @Autowired
    private ProductService productService;
    
    @GetMapping("/productCatalogue")
    public String productCatalogue(Model model) {
        model.addAttribute("products", productService.getActiveProducts());
        return "productCatalogue";
    }
}
```

### `src/main/java/com/chocoluxe/controller/AdminProductController.java`
```java
package com.chocoluxe.controller;

import com.chocoluxe.model.Product;
import com.chocoluxe.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

@Controller
public class AdminProductController {
    
    @Autowired
    private ProductService productService;
    
    @GetMapping("/dashboard")
    public String dashboard(Model model) {
        model.addAttribute("products", productService.getAllProducts());
        model.addAttribute("product", new Product()); // For form binding
        return "productManagement";
    }
    
    @PostMapping("/dashboard/product/create")
    public String createProduct(@ModelAttribute Product product) {
        productService.createProduct(product);
        return "redirect:/dashboard";
    }
    
    @PostMapping("/dashboard/product/update")
    public String updateProduct(@ModelAttribute Product product) {
        productService.updateProduct(product);
        return "redirect:/dashboard";
    }
    
    @PostMapping("/dashboard/product/delete")
    public String deleteProduct(@RequestParam int id) {
        productService.deleteProduct(id);
        return "redirect:/dashboard";
    }
}
```

---

## 6. Authentication Controller

### `src/main/java/com/chocoluxe/controller/AuthController.java`
```java
package com.chocoluxe.controller;

import com.chocoluxe.model.Customer;
import com.chocoluxe.service.AuthService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
public class AuthController {
    
    @Autowired
    private AuthService authService;
    
    @GetMapping("/")
    public String home() {
        return "authentication";
    }
    
    @PostMapping("/register")
    public String register(@RequestParam String fullName,
                          @RequestParam String email,
                          @RequestParam String password,
                          HttpSession session) {
        Customer customer = authService.register(fullName, email, password);
        if (customer != null) {
            session.setAttribute("customerId", customer.getId());
            session.setAttribute("customerName", customer.getFullName());
            return "redirect:/productCatalogue";
        }
        return "authentication"; // with error message
    }
    
    @PostMapping("/login")
    public String login(@RequestParam String email,
                       @RequestParam String password,
                       HttpSession session) {
        Customer customer = authService.authenticate(email, password);
        if (customer != null) {
            session.setAttribute("customerId", customer.getId());
            session.setAttribute("customerName", customer.getFullName());
            return "redirect:/productCatalogue";
        }
        return "authentication"; // with error message
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}
```

---

## 7. Filter Implementation

### `src/main/java/com/chocoluxe/filter/CustomerAuthFilter.java`
```java
package com.chocoluxe.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter(urlPatterns = {"/productCart", "/checkout", "/account", "/trackOrder", "/addReview"})
public class CustomerAuthFilter implements Filter {
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                        FilterChain chain) throws IOException, ServletException {
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        if (session == null || session.getAttribute("customerId") == null) {
            httpResponse.sendRedirect("/ChocoLuxeProject/");
            return;
        }
        
        chain.doFilter(request, response);
    }
}
```

---

## 8. Update spring-servlet.xml

Add component scan for all packages:
```xml
<context:component-scan base-package="com.chocoluxe" />
```

---

## 9. Update pom.xml Dependencies

Add these dependencies:
```xml
<!-- Spring JDBC -->
<dependency>
    <groupId>org.springframework</groupId>
    <artifactId>spring-jdbc</artifactId>
    <version>${spring.version}</version>
</dependency>

<!-- MySQL Connector -->
<dependency>
    <groupId>mysql</groupId>
    <artifactId>mysql-connector-java</artifactId>
    <version>8.0.33</version>
</dependency>

<!-- BCrypt -->
<dependency>
    <groupId>org.mindrot</groupId>
    <artifactId>jbcrypt</artifactId>
    <version>0.4</version>
</dependency>
```

---

## 10. JSP Example (productCatalogue.jsp)

```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Product Catalogue</title>
</head>
<body>
    <h1>Chocolate Products</h1>
    
    <c:forEach var="product" items="${products}">
        <div class="product-card">
            <img src="${product.imagePath}" alt="${product.name}">
            <h3>${product.name}</h3>
            <p>${product.description}</p>
            <p>Price: RM ${product.price}</p>
            <p>Stock: ${product.stockQty}</p>
            <form action="/ChocoLuxeProject/cart/add" method="post">
                <input type="hidden" name="productId" value="${product.id}">
                <input type="number" name="quantity" value="1" min="1" max="${product.stockQty}">
                <button type="submit">Add to Cart</button>
            </form>
        </div>
    </c:forEach>
</body>
</html>
```

---

**Use these templates as starting points. Adapt them to your specific needs.**

