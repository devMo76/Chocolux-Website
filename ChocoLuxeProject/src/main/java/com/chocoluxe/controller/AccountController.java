package com.chocoluxe.controller;

import com.chocoluxe.model.Customer;
import com.chocoluxe.service.CustomerService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

/**
 * Controller for customer account management.
 */
@Controller
public class AccountController {
    
    @Autowired
    private CustomerService customerService;
    
    /**
     * Display account page.
     */
    @GetMapping("/account")
    public String account(Model model, HttpSession session) {
        Integer customerId = (Integer) session.getAttribute("customerId");
        
        if (customerId == null) {
            return "redirect:/";
        }
        
        Customer customer = customerService.getById(customerId);
        model.addAttribute("customer", customer);
        
        return "account";
    }
    
    /**
     * Update customer profile.
     */
    @PostMapping("/account/update")
    public String updateAccount(@RequestParam String fullName,
                               @RequestParam String phone,
                               @RequestParam String address,
                               HttpSession session,
                               Model model) {
        
        Integer customerId = (Integer) session.getAttribute("customerId");
        
        if (customerId == null) {
            return "redirect:/";
        }
        
        Customer customer = customerService.getById(customerId);
        customer.setFullName(fullName);
        customer.setPhone(phone);
        customer.setAddress(address);
        
        customerService.updateCustomer(customer);
        
        // Update session
        session.setAttribute("customerName", fullName);
        
        model.addAttribute("customer", customer);
        model.addAttribute("successMessage", "Profile updated successfully!");
        
        return "account";
    }
    
    /**
     * Update password.
     */
    @PostMapping("/account/password")
    public String updatePassword(@RequestParam String currentPassword,
                                @RequestParam String newPassword,
                                @RequestParam String confirmPassword,
                                HttpSession session,
                                Model model) {
        
        Integer customerId = (Integer) session.getAttribute("customerId");
        String email = (String) session.getAttribute("customerEmail");
        
        if (customerId == null) {
            return "redirect:/";
        }
        
        // Verify current password
        Customer customer = customerService.authenticate(email, currentPassword);
        if (customer == null) {
            model.addAttribute("customer", customerService.getById(customerId));
            model.addAttribute("error", "Current password is incorrect");
            return "account";
        }
        
        // Validate new password
        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("customer", customerService.getById(customerId));
            model.addAttribute("error", "New passwords do not match");
            return "account";
        }
        
        if (newPassword.length() < 6) {
            model.addAttribute("customer", customerService.getById(customerId));
            model.addAttribute("error", "Password must be at least 6 characters");
            return "account";
        }
        
        customerService.updatePassword(customerId, newPassword);
        
        model.addAttribute("customer", customerService.getById(customerId));
        model.addAttribute("successMessage", "Password updated successfully!");
        
        return "account";
    }
}

