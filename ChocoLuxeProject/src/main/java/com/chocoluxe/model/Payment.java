package com.chocoluxe.model;

import java.time.LocalDateTime;

/**
 * Payment entity representing payment records for orders.
 * Used for: Checkout, Reports (Transaction History)
 */
public class Payment {
    private int id;
    private int orderId;
    private String paymentMethod; // "CARD" or "CASH"
    private String status; // "SUCCESS" or "FAILED"
    private String reference; // Payment reference number
    private LocalDateTime paidAt;
    
    public Payment() {}
    
    public Payment(int orderId, String paymentMethod, String status, String reference) {
        this.orderId = orderId;
        this.paymentMethod = paymentMethod;
        this.status = status;
        this.reference = reference;
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public int getOrderId() {
        return orderId;
    }
    
    public void setOrderId(int orderId) {
        this.orderId = orderId;
    }
    
    public String getPaymentMethod() {
        return paymentMethod;
    }
    
    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }
    
    public String getStatus() {
        return status;
    }
    
    public void setStatus(String status) {
        this.status = status;
    }
    
    public String getReference() {
        return reference;
    }
    
    public void setReference(String reference) {
        this.reference = reference;
    }
    
    public LocalDateTime getPaidAt() {
        return paidAt;
    }
    
    public void setPaidAt(LocalDateTime paidAt) {
        this.paidAt = paidAt;
    }
}

