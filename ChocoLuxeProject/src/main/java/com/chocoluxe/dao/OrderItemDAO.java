package com.chocoluxe.dao;

import com.chocoluxe.model.OrderItem;
import java.util.List;

/**
 * DAO interface for OrderItem entity.
 * Defines data access operations for order line items.
 */
public interface OrderItemDAO {
    
    /**
     * Create a new order item.
     */
    void create(OrderItem orderItem);
    
    /**
     * Get order item by ID.
     */
    OrderItem getById(int id);
    
    /**
     * Get all order items for a specific order.
     */
    List<OrderItem> getOrderItemsByOrderId(int orderId);
    
    /**
     * Get all order items.
     */
    List<OrderItem> getAll();
    
    /**
     * Update order item.
     */
    void update(OrderItem orderItem);
    
    /**
     * Delete order item by ID.
     */
    void delete(int id);
}

