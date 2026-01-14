package com.chocoluxe.dao;

import com.chocoluxe.model.Order;
import java.math.BigDecimal;
import java.util.List;

/**
 * DAO interface for Order entity.
 * Defines data access operations for customer orders.
 */
public interface OrderDAO {
    
    /**
     * Create a new order.
     */
    void create(Order order);
    
    /**
     * Get order by ID.
     */
    Order getById(int id);
    
    /**
     * Get all orders.
     */
    List<Order> getAll();
    
    /**
     * Get all orders for a specific customer (for order tracking).
     */
    List<Order> getOrdersByCustomerId(int customerId);
    
    /**
     * Update order (especially status).
     */
    void update(Order order);
    
    /**
     * Delete order by ID.
     */
    void delete(int id);
    
    /**
     * Get total sales amount (for reports).
     */
    BigDecimal getTotalSalesAmount();
    
    /**
     * Get total order count (for reports).
     */
    int getTotalOrderCount();
}

