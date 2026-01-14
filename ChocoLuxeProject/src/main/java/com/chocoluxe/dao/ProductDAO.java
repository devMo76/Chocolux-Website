package com.chocoluxe.dao;

import com.chocoluxe.model.Product;
import java.util.List;

/**
 * DAO interface for Product entity.
 * Defines data access operations for chocolate products.
 */
public interface ProductDAO {
    
    /**
     * Create a new product.
     */
    void create(Product product);
    
    /**
     * Get product by ID.
     */
    Product getById(int id);
    
    /**
     * Get all products.
     */
    List<Product> getAll();
    
    /**
     * Get only active products (for customer catalogue).
     */
    List<Product> getActiveProducts();
    
    /**
     * Update product information.
     */
    void update(Product product);
    
    /**
     * Delete product by ID.
     */
    void delete(int id);
}

