package com.chocoluxe.model;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * Product entity representing chocolate products.
 * Used for: Product Catalogue, Cart, Admin Product Management (CRUD)
 */
public class Product {
    private int id;
    private String name;
    private String description;
    private BigDecimal price;
    private int stockQty;
    private String imagePath;
    private boolean isActive;
    private LocalDateTime createdAt;
    
    public Product() {}
    
    public Product(String name, String description, BigDecimal price, int stockQty, String imagePath) {
        this.name = name;
        this.description = description;
        this.price = price;
        this.stockQty = stockQty;
        this.imagePath = imagePath;
        this.isActive = true;
    }
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getName() {
        return name;
    }
    
    public void setName(String name) {
        this.name = name;
    }
    
    public String getDescription() {
        return description;
    }
    
    public void setDescription(String description) {
        this.description = description;
    }
    
    public BigDecimal getPrice() {
        return price;
    }
    
    public void setPrice(BigDecimal price) {
        this.price = price;
    }
    
    public int getStockQty() {
        return stockQty;
    }
    
    public void setStockQty(int stockQty) {
        this.stockQty = stockQty;
    }
    
    public String getImagePath() {
        return imagePath;
    }
    
    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }
    
    public boolean isActive() {
        return isActive;
    }
    
    public void setActive(boolean active) {
        isActive = active;
    }
    
    public LocalDateTime getCreatedAt() {
        return createdAt;
    }
    
    public void setCreatedAt(LocalDateTime createdAt) {
        this.createdAt = createdAt;
    }
}

