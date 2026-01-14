package com.chocoluxe.service;

import com.chocoluxe.dao.ProductDAO;
import com.chocoluxe.model.Product;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Service layer for Product operations.
 * Handles business logic for product management.
 */
@Service
public class ProductService {
    
    @Autowired
    private ProductDAO productDAO;
    
    /**
     * Get all products (for admin).
     */
    public List<Product> getAllProducts() {
        return productDAO.getAll();
    }
    
    /**
     * Get only active products (for customer catalogue).
     */
    public List<Product> getActiveProducts() {
        return productDAO.getActiveProducts();
    }
    
    /**
     * Get product by ID.
     */
    public Product getProductById(int id) {
        return productDAO.getById(id);
    }
    
    /**
     * Create new product.
     */
    public void createProduct(Product product) {
        productDAO.create(product);
    }
    
    /**
     * Update product.
     */
    public void updateProduct(Product product) {
        productDAO.update(product);
    }
    
    /**
     * Delete product.
     */
    public void deleteProduct(int id) {
        productDAO.delete(id);
    }
    
    /**
     * Update product stock after order.
     */
    public void updateStock(int productId, int quantityChange) {
        Product product = productDAO.getById(productId);
        if (product != null) {
            int newStock = product.getStockQty() + quantityChange;
            if (newStock >= 0) {
                product.setStockQty(newStock);
                productDAO.update(product);
            }
        }
    }
    
    /**
     * Check if product has sufficient stock.
     */
    public boolean hasStock(int productId, int quantity) {
        Product product = productDAO.getById(productId);
        return product != null && product.getStockQty() >= quantity;
    }
}

