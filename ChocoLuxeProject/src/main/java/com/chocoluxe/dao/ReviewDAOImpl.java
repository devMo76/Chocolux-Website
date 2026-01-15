package com.chocoluxe.dao;

import com.chocoluxe.model.Review;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.sql.DataSource;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO implementation for Review entity using JDBC.
 */
@Repository
public class ReviewDAOImpl implements ReviewDAO {
    
    @Autowired
    private DataSource dataSource;
    
    @Override
    public void create(Review review) {
        String sql = "INSERT INTO reviews (customer_id, product_id, rating, comment) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            pstmt.setInt(1, review.getCustomerId());
            pstmt.setInt(2, review.getProductId());
            pstmt.setInt(3, review.getRating());
            pstmt.setString(4, review.getComment());
            
            pstmt.executeUpdate();
            
            try (ResultSet rs = pstmt.getGeneratedKeys()) {
                if (rs.next()) {
                    review.setId(rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error creating review", e);
        }
    }
    
    @Override
    public Review getById(int id) {
        String sql = "SELECT r.*, c.full_name as customer_name FROM reviews r " +
                     "LEFT JOIN customers c ON r.customer_id = c.id WHERE r.id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToReview(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    @Override
    public List<Review> getReviewsByProductId(int productId) {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT r.*, c.full_name as customer_name FROM reviews r " +
                     "LEFT JOIN customers c ON r.customer_id = c.id WHERE r.product_id = ? ORDER BY r.created_at DESC";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, productId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                reviews.add(mapResultSetToReview(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reviews;
    }
    
    @Override
    public List<Review> getReviewsByCustomerId(int customerId) {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT r.*, c.full_name as customer_name, p.name as product_name FROM reviews r " +
                     "LEFT JOIN customers c ON r.customer_id = c.id " +
                     "LEFT JOIN products p ON r.product_id = p.id " +
                     "WHERE r.customer_id = ? ORDER BY r.created_at DESC";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, customerId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                reviews.add(mapResultSetToReview(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reviews;
    }
    
    @Override
    public List<Review> getAll() {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT r.*, c.full_name as customer_name FROM reviews r " +
                     "LEFT JOIN customers c ON r.customer_id = c.id ORDER BY r.created_at DESC";
        
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                reviews.add(mapResultSetToReview(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reviews;
    }
    
    @Override
    public void update(Review review) {
        String sql = "UPDATE reviews SET customer_id = ?, product_id = ?, rating = ?, comment = ? WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, review.getCustomerId());
            pstmt.setInt(2, review.getProductId());
            pstmt.setInt(3, review.getRating());
            pstmt.setString(4, review.getComment());
            pstmt.setInt(5, review.getId());
            
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error updating review", e);
        }
    }
    
    @Override
    public void delete(int id) {
        String sql = "DELETE FROM reviews WHERE id = ?";
        
        try (Connection conn = dataSource.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
            throw new RuntimeException("Error deleting review", e);
        }
    }
    
    private Review mapResultSetToReview(ResultSet rs) throws SQLException {
        Review review = new Review();
        review.setId(rs.getInt("id"));
        review.setCustomerId(rs.getInt("customer_id"));
        review.setProductId(rs.getInt("product_id"));
        review.setRating(rs.getInt("rating"));
        review.setComment(rs.getString("comment"));
        
        // Try to get customer_name if available (from JOIN)
        try {
            String customerName = rs.getString("customer_name");
            if (customerName != null) {
                review.setCustomerName(customerName);
            }
        } catch (SQLException e) {
            // Column doesn't exist in this query, ignore
        }
        
        // Try to get product_name if available (from JOIN)
        try {
            String productName = rs.getString("product_name");
            if (productName != null) {
                review.setProductName(productName);
            }
        } catch (SQLException e) {
            // Column doesn't exist in this query, ignore
        }
        
        Timestamp timestamp = rs.getTimestamp("created_at");
        if (timestamp != null) {
            review.setCreatedAt(timestamp.toLocalDateTime());
        }
        
        return review;
    }
}

