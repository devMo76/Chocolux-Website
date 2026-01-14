package com.chocoluxe.controller;

import com.chocoluxe.model.Product;
import com.chocoluxe.model.Review;
import com.chocoluxe.service.ProductService;
import com.chocoluxe.service.ReviewService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

/**
 * Controller for product catalogue (customer view).
 */
@Controller
public class ProductController {
    
    @Autowired
    private ProductService productService;
    
    @Autowired
    private ReviewService reviewService;
    
    /**
     * Display product catalogue.
     */
    @GetMapping("/productCatalogue")
    public String productCatalogue(Model model, HttpSession session) {
        List<Product> products = productService.getActiveProducts();
        model.addAttribute("products", products);
        
        // Get cart count for navbar
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        int cartCount = 0;
        if (cart != null) {
            for (int qty : cart.values()) {
                cartCount += qty;
            }
        }
        model.addAttribute("cartCount", cartCount);
        
        return "productCatalogue";
    }
    
    /**
     * Display product details (optional).
     */
    @GetMapping("/product")
    public String productDetails(@RequestParam int id, Model model) {
        Product product = productService.getProductById(id);
        if (product == null) {
            return "redirect:/productCatalogue";
        }
        
        List<Review> reviews = reviewService.getReviewsByProductId(id);
        
        model.addAttribute("product", product);
        model.addAttribute("reviews", reviews);
        
        return "productDetails"; // Create this JSP if needed
    }
}

