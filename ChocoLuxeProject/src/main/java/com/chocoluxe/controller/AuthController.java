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
 * Controller for customer authentication (login/register/logout).
 */
@Controller
public class AuthController {
    
    @Autowired
    private CustomerService customerService;
    
    /**
     * Show login/register page.
     */
    @GetMapping("/")
    public String home(HttpSession session) {
        // If already logged in, redirect to catalogue
        if (session.getAttribute("customerId") != null) {
            return "redirect:/productCatalogue";
        }
        return "authentication";
    }
    
    /**
     * Process customer registration.
     */
    @PostMapping("/register")
    public String register(@RequestParam String fullName,
                          @RequestParam String email,
                          @RequestParam String password,
                          @RequestParam String confirmPassword,
                          HttpSession session,
                          Model model) {
        
        // Validate passwords match
        if (!password.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match");
            return "authentication";
        }
        
        // Validate password length
        if (password.length() < 6) {
            model.addAttribute("error", "Password must be at least 6 characters");
            return "authentication";
        }
        
        // Attempt registration
        Customer customer = customerService.register(fullName, email, password);
        
        if (customer == null) {
            model.addAttribute("error", "Email already registered");
            return "authentication";
        }
        
        // Login the user
        session.setAttribute("customerId", customer.getId());
        session.setAttribute("customerName", customer.getFullName());
        session.setAttribute("customerEmail", customer.getEmail());
        
        return "redirect:/productCatalogue";
    }
    
    /**
     * Process customer login.
     */
    @PostMapping("/login")
    public String login(@RequestParam String email,
                       @RequestParam String password,
                       HttpSession session,
                       Model model) {
        
        Customer customer = customerService.authenticate(email, password);
        
        if (customer == null) {
            model.addAttribute("error", "Invalid email or password");
            return "authentication";
        }
        
        // Set session attributes
        session.setAttribute("customerId", customer.getId());
        session.setAttribute("customerName", customer.getFullName());
        session.setAttribute("customerEmail", customer.getEmail());
        
        return "redirect:/productCatalogue";
    }
    
    /**
     * Process logout.
     */
    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }
}

