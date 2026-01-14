package com.chocoluxe.controller;

import com.chocoluxe.model.Order;
import com.chocoluxe.model.OrderItem;
import com.chocoluxe.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * Controller for admin order management.
 */
@Controller
public class AdminOrderController {
    
    @Autowired
    private OrderService orderService;
    
    /**
     * Display order management page.
     */
    @GetMapping("/orderManagement")
    public String orderManagement(Model model, HttpSession session) {
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        List<Order> orders = orderService.getAllOrders();
        model.addAttribute("orders", orders);
        
        return "orderManagement";
    }
    
    /**
     * Update order status.
     */
    @PostMapping("/orderManagement/status")
    public String updateOrderStatus(@RequestParam int orderId,
                                   @RequestParam String status,
                                   HttpSession session) {
        
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        orderService.updateOrderStatus(orderId, status);
        return "redirect:/orderManagement";
    }
    
    /**
     * View order details (for admin).
     */
    @GetMapping("/orderManagement/details")
    public String orderDetails(@RequestParam int id, Model model, HttpSession session) {
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        Order order = orderService.getOrderById(id);
        List<OrderItem> orderItems = orderService.getOrderItems(id);
        
        model.addAttribute("order", order);
        model.addAttribute("orderItems", orderItems);
        model.addAttribute("orders", orderService.getAllOrders());
        
        return "orderManagement";
    }
}

