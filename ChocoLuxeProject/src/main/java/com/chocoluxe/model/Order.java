package com.chocoluxe.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * Order entity representing a customer order.
 * Used for: Checkout, Order Tracking, Order Management, Reports
 */
public class Order {
    private int id;
    private int customerId;
    private String status; // PLACED, PAID, SHIPPED, DELIVERED, CANCELLED
    private BigDecimal totalAmount;
    private LocalDateTime createdAt;
    
    // Optional: For displaying customer name in admin views
    private String customerName;
    
    public Order() {}
    
    public Order(int customerId, String status, BigDecimal totalAmount) {
        this.customerId = customerId;
        this.status = status;
        this.totalAmount = totalAmount;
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
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public BigDecimal getTotalAmount() {
        return totalAmount;
    }
    
    public void setTotalAmount(BigDecimal totalAmount) {
        this.totalAmount = totalAmount;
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
}

