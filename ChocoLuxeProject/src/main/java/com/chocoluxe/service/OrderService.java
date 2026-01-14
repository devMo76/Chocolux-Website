package com.chocoluxe.service;

import com.chocoluxe.dao.OrderDAO;
import com.chocoluxe.dao.OrderItemDAO;
import com.chocoluxe.dao.PaymentDAO;
import com.chocoluxe.dao.ProductDAO;
import com.chocoluxe.model.Order;
import com.chocoluxe.model.OrderItem;
import com.chocoluxe.model.Payment;
import com.chocoluxe.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

/**
 * Service layer for Order operations.
 * Handles business logic for order management, checkout, and tracking.
 */
@Service
public class OrderService {
    
    @Autowired
    private OrderDAO orderDAO;
    
    @Autowired
    private OrderItemDAO orderItemDAO;
    
    @Autowired
    private PaymentDAO paymentDAO;
    
    @Autowired
    private ProductDAO productDAO;
    
    /**
     * Create order from cart items.
     * @param customerId Customer placing the order
     * @param cartItems Map of productId -> quantity
     * @param paymentMethod Payment method (CARD or CASH)
     * @return Created order, or null if failed
     */
    public Order createOrder(int customerId, Map<Integer, Integer> cartItems, String paymentMethod) {
        if (cartItems == null || cartItems.isEmpty()) {
            return null;
        }
        
        // Calculate total and validate stock
        BigDecimal total = BigDecimal.ZERO;
        for (Map.Entry<Integer, Integer> entry : cartItems.entrySet()) {
            Product product = productDAO.getById(entry.getKey());
            if (product == null || product.getStockQty() < entry.getValue()) {
                return null; // Invalid product or insufficient stock
            }
            BigDecimal lineTotal = product.getPrice().multiply(BigDecimal.valueOf(entry.getValue()));
            total = total.add(lineTotal);
        }
        
        // Create order
        Order order = new Order(customerId, "PLACED", total);
        orderDAO.create(order);
        
        // Create order items and update stock
        for (Map.Entry<Integer, Integer> entry : cartItems.entrySet()) {
            Product product = productDAO.getById(entry.getKey());
            
            OrderItem orderItem = new OrderItem(
                order.getId(),
                entry.getKey(),
                entry.getValue(),
                product.getPrice()
            );
            orderItemDAO.create(orderItem);
            
            // Reduce stock
            product.setStockQty(product.getStockQty() - entry.getValue());
            productDAO.update(product);
        }
        
        // Create payment record
        String reference = "PAY-" + System.currentTimeMillis();
        Payment payment = new Payment(order.getId(), paymentMethod, "SUCCESS", reference);
        paymentDAO.create(payment);
        
        // Update order status to PAID
        order.setStatus("PAID");
        orderDAO.update(order);
        
        return order;
    }
    
    /**
     * Get order by ID.
     */
    public Order getOrderById(int id) {
        return orderDAO.getById(id);
    }
    
    /**
     * Get all orders (for admin).
     */
    public List<Order> getAllOrders() {
        return orderDAO.getAll();
    }
    
    /**
     * Get orders for a specific customer.
     */
    public List<Order> getOrdersByCustomerId(int customerId) {
        return orderDAO.getOrdersByCustomerId(customerId);
    }
    
    /**
     * Get order items for an order.
     */
    public List<OrderItem> getOrderItems(int orderId) {
        return orderItemDAO.getOrderItemsByOrderId(orderId);
    }
    
    /**
     * Update order status (admin function).
     */
    public void updateOrderStatus(int orderId, String status) {
        Order order = orderDAO.getById(orderId);
        if (order != null) {
            order.setStatus(status);
            orderDAO.update(order);
        }
    }
    
    /**
     * Get payment for an order.
     */
    public Payment getPaymentByOrderId(int orderId) {
        return paymentDAO.getByOrderId(orderId);
    }
    
    /**
     * Cancel order (restores stock).
     */
    public void cancelOrder(int orderId) {
        Order order = orderDAO.getById(orderId);
        if (order != null && !"CANCELLED".equals(order.getStatus())) {
            // Restore stock
            List<OrderItem> items = orderItemDAO.getOrderItemsByOrderId(orderId);
            for (OrderItem item : items) {
                Product product = productDAO.getById(item.getProductId());
                if (product != null) {
                    product.setStockQty(product.getStockQty() + item.getQuantity());
                    productDAO.update(product);
                }
            }
            
            // Update order status
            order.setStatus("CANCELLED");
            orderDAO.update(order);
        }
    }
}

