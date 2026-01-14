package com.chocoluxe.dao;

import com.chocoluxe.model.Order;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.math.BigDecimal;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO implementation for Order entity using JDBC.
 */
@Repository
public class OrderDAOImpl implements OrderDAO {
    
    @Autowired
    private DataSource dataSource;
    
    @Override
    public void create(Order order) {
        String sql = "INSERT INTO orders (customer_id, status, total_amount) VALUES (?, ?, ?)";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, order.getCustomerId());
            pstmt.setString(2, order.getStatus());
            pstmt.setBigDecimal(3, order.getTotalAmount());
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    order.setId(rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error creating order", e);
        }
    }
    
    @Override
    public Order getById(int id) {
        String sql = "SELECT o.*, c.full_name as customer_name FROM orders o " +
                     "LEFT JOIN customers c ON o.customer_id = c.id WHERE o.id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToOrder(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    @Override
    public List<Order> getAll() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, c.full_name as customer_name FROM orders o " +
                     "LEFT JOIN customers c ON o.customer_id = c.id ORDER BY o.created_at DESC";
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                orders.add(mapResultSetToOrder(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }
    
    @Override
    public List<Order> getOrdersByCustomerId(int customerId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE customer_id = ? ORDER BY created_at DESC";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                orders.add(mapResultSetToOrder(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }
    
    @Override
    public void update(Order order) {
        String sql = "UPDATE orders SET customer_id = ?, status = ?, total_amount = ? WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, order.getCustomerId());
            pstmt.setString(2, order.getStatus());
            pstmt.setBigDecimal(3, order.getTotalAmount());
            pstmt.setInt(4, order.getId());
            
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error updating order", e);
        }
    }
    
    @Override
    public void delete(int id) {
        String sql = "DELETE FROM orders WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error deleting order", e);
        }
    }
    
    @Override
    public BigDecimal getTotalSalesAmount() {
        String sql = "SELECT SUM(total_amount) as total FROM orders WHERE status != 'CANCELLED'";
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                BigDecimal total = rs.getBigDecimal("total");
                return total != null ? total : BigDecimal.ZERO;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }
    
    @Override
    public int getTotalOrderCount() {
        String sql = "SELECT COUNT(*) as count FROM orders WHERE status != 'CANCELLED'";
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            if (rs.next()) {
                return rs.getInt("count");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    private Order mapResultSetToOrder(ResultSet rs) throws SQLException {
        Order order = new Order();
        order.setId(rs.getInt("id"));
        order.setCustomerId(rs.getInt("customer_id"));
        order.setStatus(rs.getString("status"));
        order.setTotalAmount(rs.getBigDecimal("total_amount"));
        
        // Try to get customer_name if available (from JOIN)
        try {
            String customerName = rs.getString("customer_name");
            if (customerName != null) {
                order.setCustomerName(customerName);
            }
        } catch (SQLException e) {
            // Column doesn't exist in this query, ignore
        }
        
        Timestamp timestamp = rs.getTimestamp("created_at");
        if (timestamp != null) {
            order.setCreatedAt(timestamp.toLocalDateTime());
        }
        
        return order;
    }
}

