package com.chocoluxe.service;

import com.chocoluxe.dao.CustomerDAO;
import com.chocoluxe.model.Customer;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Service layer for Customer operations.
 * Handles business logic for customer management and authentication.
 */
@Service
public class CustomerService {
    
    @Autowired
    private CustomerDAO customerDAO;
    
    /**
     * Register a new customer with password hashing.
     */
    public Customer register(String fullName, String email, String password) {
        // Check if email already exists
        Customer existing = customerDAO.findByEmail(email);
        if (existing != null) {
            return null; // Email already registered
        }
        
        // Hash the password
        String passwordHash = BCrypt.hashpw(password, BCrypt.gensalt());
        
        Customer customer = new Customer(fullName, email, passwordHash);
        customerDAO.create(customer);
        return customer;
    }
    
    /**
     * Authenticate customer login.
     */
    public Customer authenticate(String email, String password) {
        Customer customer = customerDAO.findByEmail(email);
        if (customer != null && BCrypt.checkpw(password, customer.getPasswordHash())) {
            return customer;
        }
        return null;
    }
    
    /**
     * Get customer by ID.
     */
    public Customer getById(int id) {
        return customerDAO.getById(id);
    }
    
    /**
     * Get customer by email.
     */
    public Customer findByEmail(String email) {
        return customerDAO.findByEmail(email);
    }
    
    /**
     * Get all customers.
     */
    public List<Customer> getAllCustomers() {
        return customerDAO.getAll();
    }
    
    /**
     * Update customer profile.
     */
    public void updateCustomer(Customer customer) {
        customerDAO.update(customer);
    }
    
    /**
     * Update customer password.
     */
    public void updatePassword(int customerId, String newPassword) {
        Customer customer = customerDAO.getById(customerId);
        if (customer != null) {
            String passwordHash = BCrypt.hashpw(newPassword, BCrypt.gensalt());
            customer.setPasswordHash(passwordHash);
            customerDAO.update(customer);
        }
    }
    
    /**
     * Delete customer.
     */
    public void deleteCustomer(int id) {
        customerDAO.delete(id);
    }
}

