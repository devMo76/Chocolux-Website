package com.chocoluxe.controller;

import com.chocoluxe.model.Product;
import com.chocoluxe.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.List;

/**
 * Controller for admin product management (CRUD).
 */
@Controller
public class AdminProductController {
    
    @Autowired
    private ProductService productService;
    
    /**
     * Display product management dashboard.
     */
    @GetMapping("/dashboard")
    public String dashboard(Model model, HttpSession session) {
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        List<Product> products = productService.getAllProducts();
        model.addAttribute("products", products);
        model.addAttribute("product", new Product());
        
        return "productManagement";
    }
    
    /**
     * Create new product.
     */
    @PostMapping("/dashboard/product/create")
    public String createProduct(@RequestParam String name,
                               @RequestParam String description,
                               @RequestParam BigDecimal price,
                               @RequestParam int stockQty,
                               @RequestParam(required = false) String imagePath,
                               HttpSession session,
                               Model model) {
        
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        Product product = new Product(name, description, price, stockQty, imagePath);
        productService.createProduct(product);
        
        return "redirect:/dashboard";
    }
    
    /**
     * Update existing product.
     */
    @PostMapping("/dashboard/product/update")
    public String updateProduct(@RequestParam int id,
                               @RequestParam String name,
                               @RequestParam String description,
                               @RequestParam BigDecimal price,
                               @RequestParam int stockQty,
                               @RequestParam(required = false) String imagePath,
                               @RequestParam(required = false) boolean isActive,
                               HttpSession session) {
        
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        Product product = productService.getProductById(id);
        if (product != null) {
            product.setName(name);
            product.setDescription(description);
            product.setPrice(price);
            product.setStockQty(stockQty);
            if (imagePath != null && !imagePath.isEmpty()) {
                product.setImagePath(imagePath);
            }
            product.setActive(isActive);
            productService.updateProduct(product);
        }
        
        return "redirect:/dashboard";
    }
    
    /**
     * Delete product.
     */
    @PostMapping("/dashboard/product/delete")
    public String deleteProduct(@RequestParam int id, HttpSession session) {
        if (session.getAttribute("staffId") == null) {
            return "redirect:/staffAuth";
        }
        
        productService.deleteProduct(id);
        return "redirect:/dashboard";
    }
}

