package com.chocoluxe.service;

import com.chocoluxe.dao.StaffDAO;
import com.chocoluxe.model.Staff;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Service layer for Staff operations.
 * Handles business logic for staff management and authentication.
 */
@Service
public class StaffService {
    
    @Autowired
    private StaffDAO staffDAO;
    
    /**
     * Authenticate staff login.
     */
    public Staff authenticate(String email, String password) {
        Staff staff = staffDAO.findByEmail(email);
        if (staff != null && BCrypt.checkpw(password, staff.getPasswordHash())) {
            return staff;
        }
        return null;
    }
    
    /**
     * Get staff by ID.
     */
    public Staff getById(int id) {
        return staffDAO.getById(id);
    }
    
    /**
     * Get staff by email.
     */
    public Staff findByEmail(String email) {
        return staffDAO.findByEmail(email);
    }
    
    /**
     * Get all staff members.
     */
    public List<Staff> getAllStaff() {
        return staffDAO.getAll();
    }
    
    /**
     * Create new staff account.
     */
    public Staff createStaff(String name, String email, String password, String role) {
        // Check if email already exists
        Staff existing = staffDAO.findByEmail(email);
        if (existing != null) {
            return null;
        }
        
        String passwordHash = BCrypt.hashpw(password, BCrypt.gensalt());
        Staff staff = new Staff(name, email, passwordHash, role);
        staffDAO.create(staff);
        return staff;
    }
    
    /**
     * Update staff information.
     */
    public void updateStaff(Staff staff) {
        staffDAO.update(staff);
    }
    
    /**
     * Delete staff.
     */
    public void deleteStaff(int id) {
        staffDAO.delete(id);
    }
}

