# Week 2: DAO Layer Implementation
## Phase 3 Final Demo - Data Access Object Layer

---

## 📊 STEP 1: DAO Layer Requirements Analysis

### **Why DAO Layer is Critical for Rubric**

| Rubric Criterion | Requirement | How DAO Demonstrates It |
|-----------------|-------------|------------------------|
| **Technical Difficulty (Spring MVC)** | "DAO integration" | Separate DAO layer with interfaces + implementations |
| **Technical Difficulty** | "Dependency injection" | Services inject DAOs using `@Autowired` |
| **Code Quality** | "MVC separation" | Clear separation: Model ≠ DAO ≠ Service ≠ Controller |
| **Project Implementation** | "Functional code" | CRUD operations work correctly |

### **DAO Pattern Structure**

```
Controller → Service → DAO → Database
           (Business Logic)  (Data Access)
```

**Key Points:**
- **DAO Interface**: Defines contract (what methods exist)
- **DAO Implementation**: JDBC code (how to access database)
- **Service Layer**: Uses DAO (Week 3)
- **Controller**: Uses Service (Week 4)

---

## 📋 STEP 2: Required Dependencies (pom.xml)

Add these to your `pom.xml`:

```xml
<!-- Spring JDBC (for DAO layer) -->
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

<!-- BCrypt for password hashing -->
<dependency>
    <groupId>org.mindrot</groupId>
    <artifactId>jbcrypt</artifactId>
    <version>0.4</version>
</dependency>
```

---

## 🔧 STEP 3: Database Configuration

### **DatabaseConfig.java**

Purpose: Centralized database connection configuration.

Location: `src/main/java/com/chocoluxe/config/DatabaseConfig.java`

**Why This Matters:**
- Shows Spring configuration understanding
- Enables dependency injection of DataSource
- Single point of configuration (easy to change)

---

## 📝 STEP 4: DAO Interfaces (Contracts)

### **DAO Interface Pattern**

Each entity needs:
- **Interface**: `XxxDAO.java` (defines methods)
- **Implementation**: `XxxDAOImpl.java` (JDBC code)

### **Required DAOs**

1. **CustomerDAO** - Customer CRUD + authentication
2. **StaffDAO** - Staff CRUD + authentication
3. **ProductDAO** - Product CRUD + active products
4. **OrderDAO** - Order CRUD + customer orders + reporting
5. **OrderItemDAO** - OrderItem CRUD + order details
6. **ReviewDAO** - Review CRUD + product reviews
7. **PaymentDAO** - Payment CRUD + transaction history

---

## 💻 STEP 5: DAO Implementation Pattern (JDBC)

### **Standard CRUD Methods**

Each DAO should implement:

```java
// CREATE
void create(Xxx entity);

// READ
Xxx getById(int id);
List<Xxx> getAll();

// UPDATE
void update(Xxx entity);

// DELETE
void delete(int id);
```

### **Additional Query Methods** (as needed)

- `CustomerDAO.findByEmail(String email)` - For login
- `ProductDAO.getActiveProducts()` - For catalogue
- `OrderDAO.getOrdersByCustomerId(int customerId)` - For tracking
- `OrderDAO.getTotalSalesAmount()` - For reports

---

## 🎯 STEP 6: JDBC Implementation Pattern

### **Standard Pattern**

```java
@Repository
public class XxxDAOImpl implements XxxDAO {
    
    @Autowired
    private DataSource dataSource;
    
    @Override
    public void create(Xxx entity) {
        String sql = "INSERT INTO table_name (col1, col2) VALUES (?, ?)";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, entity.getCol1());
            pstmt.setString(2, entity.getCol2());
            pstmt.executeUpdate();
            
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error creating entity", e);
        }
    }
    
    @Override
    public Xxx getById(int id) {
        String sql = "SELECT * FROM table_name WHERE id = ?";
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToEntity(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    private Xxx mapResultSetToEntity(ResultSet rs) throws SQLException {
        Xxx entity = new Xxx();
        entity.setId(rs.getInt("id"));
        entity.setCol1(rs.getString("col1"));
        // ... map all fields
        return entity;
    }
}
```

---

## ✅ STEP 7: Week 2 Completion Checklist

### **Dependencies**
- [ ] `spring-jdbc` added to pom.xml
- [ ] `mysql-connector-java` added to pom.xml
- [ ] `jbcrypt` added to pom.xml
- [ ] Run `mvn clean install` successfully

### **Database Configuration**
- [ ] `DatabaseConfig.java` created
- [ ] DataSource bean configured
- [ ] Connection tested (can connect to MySQL)

### **DAO Interfaces**
- [ ] `CustomerDAO.java` created with all methods
- [ ] `StaffDAO.java` created with all methods
- [ ] `ProductDAO.java` created with all methods
- [ ] `OrderDAO.java` created with all methods
- [ ] `OrderItemDAO.java` created with all methods
- [ ] `ReviewDAO.java` created with all methods
- [ ] `PaymentDAO.java` created with all methods

### **DAO Implementations**
- [ ] `CustomerDAOImpl.java` - All CRUD methods implemented
- [ ] `StaffDAOImpl.java` - All CRUD methods implemented
- [ ] `ProductDAOImpl.java` - All CRUD methods implemented
- [ ] `OrderDAOImpl.java` - All CRUD methods implemented
- [ ] `OrderItemDAOImpl.java` - All CRUD methods implemented
- [ ] `ReviewDAOImpl.java` - All CRUD methods implemented
- [ ] `PaymentDAOImpl.java` - All CRUD methods implemented

### **Testing**
- [ ] Each DAO can CREATE a record
- [ ] Each DAO can READ (getById, getAll)
- [ ] Each DAO can UPDATE a record
- [ ] Each DAO can DELETE a record
- [ ] No compilation errors
- [ ] No runtime exceptions

---

## 🎯 Why This Achieves 4/4 Excellent

### **Rubric Criterion 2: Technical Difficulty (Spring MVC)**
- ✅ **DAO Integration**: Separate DAO layer clearly visible
- ✅ **Dependency Injection**: `@Autowired DataSource` in DAO implementations
- ✅ **Spring Annotations**: `@Repository` on implementations
- ✅ **Framework Usage**: Using Spring JDBC template pattern

### **Rubric Criterion 3: Code Quality**
- ✅ **Separation of Concerns**: DAO only handles database access
- ✅ **Consistent Pattern**: All DAOs follow same structure
- ✅ **Proper Exception Handling**: Try-catch blocks, error messages
- ✅ **Clean Code**: Methods are focused, readable

### **Phase 3 Demo Checklist**
- ✅ **Model: DAO**: All DAOs implemented
- ✅ **Model: Database**: DAOs connect to database successfully

---

## 📝 Next Steps (After Week 2 Completion)

**Wait for confirmation before proceeding to Week 3: Service Layer**

Week 3 will implement:
- Service interfaces
- Service implementations
- Business logic (cart calculations, order creation, etc.)
- `@Autowired` injection of DAOs into Services

---

**END OF WEEK 2 GUIDE**

