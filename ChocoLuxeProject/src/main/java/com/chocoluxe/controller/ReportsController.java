package com.chocoluxe.controller;

import com.chocoluxe.model.Order;
import com.chocoluxe.model.Payment;
import com.chocoluxe.service.ReportService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.List;

/**
 * Controller for reports and analytics (admin).
 */
@Controller
public class ReportsController {
    
    @Autowired
    private ReportService reportService;
    
    /**
     * Display analytics/reports page.
     */
    @GetMapping("/reports")
    public String reports(Model model, HttpSession session) {
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        // Get statistics
        BigDecimal totalSales = reportService.getTotalSales();
        int totalOrders = reportService.getTotalOrderCount();
        int totalProducts = reportService.getTotalProductCount();
        int totalCustomers = reportService.getTotalCustomerCount();
        
        // Get order counts by status
        int pendingOrders = reportService.getOrderCountByStatus("PLACED");
        int paidOrders = reportService.getOrderCountByStatus("PAID");
        int shippedOrders = reportService.getOrderCountByStatus("SHIPPED");
        int deliveredOrders = reportService.getOrderCountByStatus("DELIVERED");
        
        // Get recent orders
        List<Order> recentOrders = reportService.getAllOrders();
        
        // Get transaction history
        List<Payment> payments = reportService.getSuccessfulPayments();
        
        model.addAttribute("totalSales", totalSales);
        model.addAttribute("totalOrders", totalOrders);
        model.addAttribute("totalProducts", totalProducts);
        model.addAttribute("totalCustomers", totalCustomers);
        model.addAttribute("pendingOrders", pendingOrders);
        model.addAttribute("paidOrders", paidOrders);
        model.addAttribute("shippedOrders", shippedOrders);
        model.addAttribute("deliveredOrders", deliveredOrders);
        model.addAttribute("recentOrders", recentOrders);
        model.addAttribute("payments", payments);
        
        return "analytics";
    }
}

