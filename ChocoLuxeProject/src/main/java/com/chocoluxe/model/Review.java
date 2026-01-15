package com.chocoluxe.model;

import java.time.LocalDateTime;

/**
 * Review entity representing customer product reviews.
 * Used for: Add Review, Product Catalogue (display reviews)
 */
public class Review {
    private int id;
    private int customerId;
    private int productId;
    private int rating; // 1-5
    private String comment;
    private LocalDateTime createdAt;
    
    // Optional: For displaying customer name in reviews
    private String customerName;
    
    // Optional: For displaying product name in reviews
    private String productName;
    
    public Review() {}
    
    public Review(int customerId, int productId, int rating, String comment) {
        this.customerId = customerId;
        this.productId = productId;
        this.rating = rating;
        this.comment = comment;
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getCustomerId() {
        return customerId;
    }
    
    public void setCustomerId(int customerId) {
        this.customerId = customerId;
    }
    
    public int getProductId() {
        return productId;
    }
    
    public void setProductId(int productId) {
        this.productId = productId;
    }
    
    public int getRating() {
        return rating;
    }
    
    public void setRating(int rating) {
        this.rating = rating;
    }
    
    public String getComment() {
        return comment;
    }
    
    public void setComment(String comment) {
        this.comment = comment;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
    
    public String getCustomerName() {
        return customerName;
    }
    
    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }
    
    public String getProductName() {
        return productName;
    }
    
    public void setProductName(String productName) {
        this.productName = productName;
    }
}

