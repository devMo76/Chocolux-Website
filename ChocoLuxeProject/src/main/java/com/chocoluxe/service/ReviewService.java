package com.chocoluxe.service;

import com.chocoluxe.dao.ReviewDAO;
import com.chocoluxe.model.Review;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

/**
 * Service layer for Review operations.
 * Handles business logic for product reviews.
 */
@Service
public class ReviewService {
    
    @Autowired
    private ReviewDAO reviewDAO;
    
    /**
     * Create a new review.
     */
    public void createReview(int customerId, int productId, int rating, String comment) {
        Review review = new Review(customerId, productId, rating, comment);
        reviewDAO.create(review);
    }
    
    /**
     * Get review by ID.
     */
    public Review getReviewById(int id) {
        return reviewDAO.getById(id);
    }
    
    /**
     * Get all reviews for a product.
     */
    public List<Review> getReviewsByProductId(int productId) {
        return reviewDAO.getReviewsByProductId(productId);
    }
    
    /**
     * Get all reviews by a customer.
     */
    public List<Review> getReviewsByCustomerId(int customerId) {
        return reviewDAO.getReviewsByCustomerId(customerId);
    }
    
    /**
     * Get all reviews.
     */
    public List<Review> getAllReviews() {
        return reviewDAO.getAll();
    }
    
    /**
     * Update review.
     */
    public void updateReview(Review review) {
        reviewDAO.update(review);
    }
    
    /**
     * Delete review.
     */
    public void deleteReview(int id) {
        reviewDAO.delete(id);
    }
}

