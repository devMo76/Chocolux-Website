package com.chocoluxe.service;

import com.chocoluxe.dao.ProductDAO;
import com.chocoluxe.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

/**
 * Service layer for Cart operations.
 * Handles shopping cart logic (session-based cart).
 */
@Service
public class CartService {
    
    @Autowired
    private ProductDAO productDAO;
    
    /**
     * Add item to cart.
     * @param cart Current cart (productId -> quantity)
     * @param productId Product to add
     * @param quantity Quantity to add
     * @return Updated cart
     */
    public Map<Integer, Integer> addToCart(Map<Integer, Integer> cart, int productId, int quantity) {
        if (cart == null) {
            cart = new HashMap<>();
        }
        
        Product product = productDAO.getById(productId);
        if (product == null || !product.isActive()) {
            return cart; // Invalid product
        }
        
        int currentQty = cart.getOrDefault(productId, 0);
        int newQty = currentQty + quantity;
        
        // Check stock availability
        if (newQty > product.getStockQty()) {
            newQty = product.getStockQty();
        }
        
        if (newQty > 0) {
            cart.put(productId, newQty);
        }
        
        return cart;
    }
    
    /**
     * Update item quantity in cart.
     */
    public Map<Integer, Integer> updateCartItem(Map<Integer, Integer> cart, int productId, int quantity) {
        if (cart == null) {
            return new HashMap<>();
        }
        
        if (quantity <= 0) {
            cart.remove(productId);
        } else {
            Product product = productDAO.getById(productId);
            if (product != null) {
                // Check stock availability
                if (quantity > product.getStockQty()) {
                    quantity = product.getStockQty();
                }
                cart.put(productId, quantity);
            }
        }
        
        return cart;
    }
    
    /**
     * Remove item from cart.
     */
    public Map<Integer, Integer> removeFromCart(Map<Integer, Integer> cart, int productId) {
        if (cart != null) {
            cart.remove(productId);
        }
        return cart;
    }
    
    /**
     * Clear entire cart.
     */
    public Map<Integer, Integer> clearCart() {
        return new HashMap<>();
    }
    
    /**
     * Calculate cart total.
     */
    public BigDecimal getCartTotal(Map<Integer, Integer> cart) {
        if (cart == null || cart.isEmpty()) {
            return BigDecimal.ZERO;
        }
        
        BigDecimal total = BigDecimal.ZERO;
        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Product product = productDAO.getById(entry.getKey());
            if (product != null) {
                BigDecimal lineTotal = product.getPrice().multiply(BigDecimal.valueOf(entry.getValue()));
                total = total.add(lineTotal);
            }
        }
        
        return total;
    }
    
    /**
     * Get cart item count.
     */
    public int getCartItemCount(Map<Integer, Integer> cart) {
        if (cart == null) {
            return 0;
        }
        
        int count = 0;
        for (int qty : cart.values()) {
            count += qty;
        }
        return count;
    }
    
    /**
     * Check if cart is empty.
     */
    public boolean isCartEmpty(Map<Integer, Integer> cart) {
        return cart == null || cart.isEmpty();
    }
}

