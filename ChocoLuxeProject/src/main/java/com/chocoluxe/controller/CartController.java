package com.chocoluxe.controller;

import com.chocoluxe.model.Product;
import com.chocoluxe.service.CartService;
import com.chocoluxe.service.ProductService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Controller for shopping cart operations.
 */
@Controller
public class CartController {

    @Autowired
    private CartService cartService;

    @Autowired
    private ProductService productService;

    /**
     * Display cart page.
     */
    @GetMapping("/productCart")
    public String viewCart(Model model, HttpSession session) {
        // Require login for cart page
        if (session.getAttribute("customerId") == null) {
            return "redirect:/";
        }

        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

        if (cart == null) {
            cart = new HashMap<>();
        }

        // Build cart items with product details
        List<Map<String, Object>> cartItems = new ArrayList<>();
        BigDecimal total = BigDecimal.ZERO;

        for (Map.Entry<Integer, Integer> entry : cart.entrySet()) {
            Product product = productService.getProductById(entry.getKey());
            if (product != null) {
                Map<String, Object> item = new HashMap<>();
                item.put("product", product);
                item.put("quantity", entry.getValue());
                BigDecimal lineTotal = product.getPrice().multiply(BigDecimal.valueOf(entry.getValue()));
                item.put("lineTotal", lineTotal);
                cartItems.add(item);
                total = total.add(lineTotal);
            }
        }

        model.addAttribute("cartItems", cartItems);
        model.addAttribute("cartTotal", total);
        model.addAttribute("cartCount", cartService.getCartItemCount(cart));

        return "productCart";
    }

    /**
     * Add item to cart.
     */
    @PostMapping("/cart/add")
    public String addToCart(@RequestParam int productId,
            @RequestParam(defaultValue = "1") int quantity,
            HttpSession session) {
        
        // Require login for cart operations
        if (session.getAttribute("customerId") == null) {
            return "redirect:/";
        }

        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

        cart = cartService.addToCart(cart, productId, quantity);
        session.setAttribute("cart", cart);

        return "redirect:/productCatalogue";
    }

    /**
     * Update cart item quantity.
     */
    @PostMapping("/cart/update")
    public String updateCart(@RequestParam int productId,
            @RequestParam int quantity,
            HttpSession session) {

        // Require login for cart page
        if (session.getAttribute("customerId") == null) {
            return "redirect:/";
        }

        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

        cart = cartService.updateCartItem(cart, productId, quantity);
        session.setAttribute("cart", cart);

        return "redirect:/productCart";
    }

    /**
     * Remove item from cart.
     */
    @PostMapping("/cart/remove")
    public String removeFromCart(@RequestParam int productId, HttpSession session) {

        // Require login for cart page
        if (session.getAttribute("customerId") == null) {
            return "redirect:/";
        }

        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");

        cart = cartService.removeFromCart(cart, productId);
        session.setAttribute("cart", cart);

        return "redirect:/productCart";
    }

    /**
     * Clear entire cart.
     */
    @PostMapping("/cart/clear")
    public String clearCart(HttpSession session) {
        // Require login for cart page
        if (session.getAttribute("customerId") == null) {
            return "redirect:/";
        }
        session.setAttribute("cart", new HashMap<Integer, Integer>());
        return "redirect:/productCart";
    }
}
