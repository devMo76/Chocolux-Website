package com.chocoluxe.dao;

import com.chocoluxe.model.Review;
import java.util.List;

/**
 * DAO interface for Review entity.
 * Defines data access operations for product reviews.
 */
public interface ReviewDAO {
    
    /**
     * Create a new review.
     */
    void create(Review review);
    
    /**
     * Get review by ID.
     */
    Review getById(int id);
    
    /**
     * Get all reviews for a specific product.
     */
    List<Review> getReviewsByProductId(int productId);
    
    /**
     * Get all reviews by a specific customer.
     */
    List<Review> getReviewsByCustomerId(int customerId);
    
    /**
     * Get all reviews.
     */
    List<Review> getAll();
    
    /**
     * Update review.
     */
    void update(Review review);
    
    /**
     * Delete review by ID.
     */
    void delete(int id);
}

