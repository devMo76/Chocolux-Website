package com.chocoluxe.dao;

import com.chocoluxe.model.Payment;
import java.util.List;

/**
 * DAO interface for Payment entity.
 * Defines data access operations for payment records.
 */
public interface PaymentDAO {
    
    /**
     * Create a new payment record.
     */
    void create(Payment payment);
    
    /**
     * Get payment by ID.
     */
    Payment getById(int id);
    
    /**
     * Get payment by order ID.
     */
    Payment getByOrderId(int orderId);
    
    /**
     * Get all payments.
     */
    List<Payment> getAll();
    
    /**
     * Get all successful payments (for transaction history).
     */
    List<Payment> getSuccessfulPayments();
    
    /**
     * Update payment.
     */
    void update(Payment payment);
    
    /**
     * Delete payment by ID.
     */
    void delete(int id);
}

