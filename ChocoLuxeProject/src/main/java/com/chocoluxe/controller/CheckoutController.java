package com.chocoluxe.controller;

import com.chocoluxe.model.Order;
import com.chocoluxe.model.Product;
import com.chocoluxe.service.CartService;
import com.chocoluxe.service.OrderService;
import com.chocoluxe.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Controller for checkout and payment processing.
 */
@Controller
public class CheckoutController {
    
    @Autowired
    private OrderService orderService;
        
    @Autowired
    private ProductService productService;
    
    /**
     * Display checkout/payment page.
     */
    @GetMapping("/checkout")
    public String checkout(Model model, HttpSession session) {
        // Require login
        if (session.getAttribute("customerId") == null) {
            return "redirect:/";
        }
        
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            return "redirect:/productCart";
        }
        
        // Build cart items with product details
        List<Map<String, Object>> cartItems = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;
        
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Product product = productService.getProductById(entry.getKey());
            if (product != null) {
                Map<String, Object> item = new HashMap<>();
                item.put("product", product);
                item.put("quantity", entry.getValue());
                BigDecimal lineTotal = product.getPrice().multiply(BigDecimal.valueOf(entry.getValue()));
                item.put("lineTotal", lineTotal);
                cartItems.add(item);
                total = total.add(lineTotal);
            }
        }
        
        model.addAttribute("cartItems", cartItems);
        model.addAttribute("cartTotal", total);
        
        return "payment";
    }
    
    /**
     * Process payment and create order.
     */
    @PostMapping("/checkout/pay")
    public String processPayment(@RequestParam String paymentMethod,
                                HttpSession session,
                                Model model) {
        
        Integer customerId = (Integer) session.getAttribute("customerId");
        if (customerId == null) {
            return "redirect:/";
        }
        
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        
        if (cart == null || cart.isEmpty()) {
            return "redirect:/productCart";
        }
        
        // Create order
        Order order = orderService.createOrder(customerId, cart, paymentMethod);
        
        if (order == null) {
            model.addAttribute("error", "Unable to process order. Please try again.");
            return "payment";
        }
        
        // Clear cart
        session.setAttribute("cart", new HashMap<Integer, Integer>());
        
        // Store order ID for confirmation
        session.setAttribute("lastOrderId", order.getId());
        
        return "redirect:/trackOrder";
    }
}

