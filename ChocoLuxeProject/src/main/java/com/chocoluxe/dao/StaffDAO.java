package com.chocoluxe.dao;

import com.chocoluxe.model.Staff;
import java.util.List;

/**
 * DAO interface for Staff entity.
 * Defines data access operations for staff/admin accounts.
 */
public interface StaffDAO {
    
    /**
     * Create a new staff account.
     */
    void create(Staff staff);
    
    /**
     * Get staff by ID.
     */
    Staff getById(int id);
    
    /**
     * Get staff by email (for login).
     */
    Staff findByEmail(String email);
    
    /**
     * Get all staff members.
     */
    List<Staff> getAll();
    
    /**
     * Update staff information.
     */
    void update(Staff staff);
    
    /**
     * Delete staff by ID.
     */
    void delete(int id);
}

