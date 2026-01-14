package com.chocoluxe.controller;

import com.chocoluxe.model.Staff;
import com.chocoluxe.service.StaffService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

/**
 * Controller for staff authentication.
 */
@Controller
public class StaffAuthController {
    
    @Autowired
    private StaffService staffService;
    
    /**
     * Show staff login page.
     */
    @GetMapping("/staffAuth")
    public String staffAuth(HttpSession session) {
        // If already logged in, redirect to dashboard
        if (session.getAttribute("staffId") != null) {
            return "redirect:/dashboard";
        }
        return "staffAuthentication";
    }
    
    /**
     * Process staff login.
     */
    @PostMapping("/staff/login")
    public String staffLogin(@RequestParam String email,
                            @RequestParam String password,
                            HttpSession session,
                            Model model) {
        
        Staff staff = staffService.authenticate(email, password);
        
        if (staff == null) {
            model.addAttribute("error", "Invalid email or password");
            return "staffAuthentication";
        }
        
        // Set session attributes
        session.setAttribute("staffId", staff.getId());
        session.setAttribute("staffName", staff.getName());
        session.setAttribute("staffRole", staff.getRole());
        
        return "redirect:/dashboard";
    }
    
    /**
     * Process staff logout.
     */
    @GetMapping("/staff/logout")
    public String staffLogout(HttpSession session) {
        session.invalidate();
        return "redirect:/staffAuth";
    }
}

