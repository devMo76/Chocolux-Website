package com.chocoluxe.controller;

import com.chocoluxe.model.Product;
import com.chocoluxe.model.Review;
import com.chocoluxe.service.ProductService;
import com.chocoluxe.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;

/**
 * Controller for product reviews.
 */
@Controller
public class ReviewController {

    @Autowired
    private ReviewService reviewService;

    @Autowired
    private ProductService productService;

    /**
     * Display add review page.
     */
    @GetMapping("/addReview")
    public String addReview(@RequestParam(required = false) String success,
                           Model model, 
                           HttpSession session) {
        Integer customerId = (Integer) session.getAttribute("customerId");

        if (customerId == null) {
            return "redirect:/";
        }

        // Show success message if redirected after successful submission
        if ("true".equals(success)) {
            model.addAttribute("successMessage", "Review submitted successfully!");
        }

        // Get all products for dropdown
        List<Product> products = productService.getActiveProducts();
        model.addAttribute("products", products);

        // Get customer's reviews
        List<Review> myReviews = reviewService.getReviewsByCustomerId(customerId);
        model.addAttribute("myReviews", myReviews);

        return "addReview";
    }

    /**
     * Process review submission.
     */
    @PostMapping("/addReview")
    public String submitReview(@RequestParam int productId,
            @RequestParam int rating,
            @RequestParam String comment,
            HttpSession session,
            Model model) {

        Integer customerId = (Integer) session.getAttribute("customerId");

        if (customerId == null) {
            return "redirect:/";
        }

        // Validate rating
        if (rating < 1 || rating > 5) {
            model.addAttribute("error", "Rating must be between 1 and 5");
            model.addAttribute("products", productService.getActiveProducts());
            return "addReview";
        }

        reviewService.createReview(customerId, productId, rating, comment);

        // Redirect to avoid form resubmission on page refresh
        return "redirect:/addReview?success=true";
    }
}
