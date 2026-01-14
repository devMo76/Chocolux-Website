package com.chocoluxe.dao;

import com.chocoluxe.model.Customer;
import java.util.List;

/**
 * DAO interface for Customer entity.
 * Defines data access operations for customer accounts.
 */
public interface CustomerDAO {
    
    /**
     * Create a new customer account.
     */
    void create(Customer customer);
    
    /**
     * Get customer by ID.
     */
    Customer getById(int id);
    
    /**
     * Get customer by email (for login).
     */
    Customer findByEmail(String email);
    
    /**
     * Get all customers.
     */
    List<Customer> getAll();
    
    /**
     * Update customer information.
     */
    void update(Customer customer);
    
    /**
     * Delete customer by ID.
     */
    void delete(int id);
}

