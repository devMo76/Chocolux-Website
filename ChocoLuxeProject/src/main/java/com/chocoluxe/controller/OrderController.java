package com.chocoluxe.controller;

import com.chocoluxe.model.Order;
import com.chocoluxe.model.OrderItem;
import com.chocoluxe.model.Payment;
import com.chocoluxe.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * Controller for order tracking (customer view).
 */
@Controller
public class OrderController {

    @Autowired
    private OrderService orderService;

    /**
     * Display order tracking page with customer's orders.
     */
    @GetMapping("/trackOrder")
    public String trackOrder(Model model, HttpSession session) {
        Integer customerId = (Integer) session.getAttribute("customerId");

        if (customerId == null) {
            return "redirect:/";
        }

        List<Order> orders = orderService.getOrdersByCustomerId(customerId);
        model.addAttribute("orders", orders);

        // Check for last order (just placed)
        Integer lastOrderId = (Integer) session.getAttribute("lastOrderId");
        if (lastOrderId != null) {
            model.addAttribute("successMessage", "Order #" + lastOrderId + " placed successfully!");
            session.removeAttribute("lastOrderId");
        }

        return "trackOrder";
    }

    /**
     * Display order details.
     */
    @GetMapping("/order/details")
    public String orderDetails(@RequestParam int id, Model model, HttpSession session) {
        Integer customerId = (Integer) session.getAttribute("customerId");

        if (customerId == null) {
            return "redirect:/";
        }

        Order order = orderService.getOrderById(id);

        // Verify order belongs to customer
        if (order == null || order.getCustomerId() != customerId) {
            return "redirect:/trackOrder";
        }

        List<OrderItem> orderItems = orderService.getOrderItems(id);
        Payment payment = orderService.getPaymentByOrderId(id);

        model.addAttribute("order", order);
        model.addAttribute("orderItems", orderItems);
        model.addAttribute("payment", payment);

        return "trackOrder"; // Or create orderDetails.jsp if needed
    }
}
