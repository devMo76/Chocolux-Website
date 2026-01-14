package com.chocoluxe.service;

import com.chocoluxe.dao.OrderDAO;
import com.chocoluxe.dao.PaymentDAO;
import com.chocoluxe.dao.ProductDAO;
import com.chocoluxe.dao.CustomerDAO;
import com.chocoluxe.model.Order;
import com.chocoluxe.model.Payment;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.math.BigDecimal;
import java.util.List;

/**
 * Service layer for Reports and Analytics.
 * Handles business logic for generating reports and statistics.
 */
@Service
public class ReportService {
    
    @Autowired
    private OrderDAO orderDAO;
    
    @Autowired
    private PaymentDAO paymentDAO;
    
    @Autowired
    private ProductDAO productDAO;
    
    @Autowired
    private CustomerDAO customerDAO;
    
    /**
     * Get total sales amount.
     */
    public BigDecimal getTotalSales() {
        return orderDAO.getTotalSalesAmount();
    }
    
    /**
     * Get total number of orders.
     */
    public int getTotalOrderCount() {
        return orderDAO.getTotalOrderCount();
    }
    
    /**
     * Get total number of products.
     */
    public int getTotalProductCount() {
        return productDAO.getAll().size();
    }
    
    /**
     * Get total number of customers.
     */
    public int getTotalCustomerCount() {
        return customerDAO.getAll().size();
    }
    
    /**
     * Get all orders for reporting.
     */
    public List<Order> getAllOrders() {
        return orderDAO.getAll();
    }
    
    /**
     * Get all successful payments (transaction history).
     */
    public List<Payment> getSuccessfulPayments() {
        return paymentDAO.getSuccessfulPayments();
    }
    
    /**
     * Get orders by status.
     */
    public int getOrderCountByStatus(String status) {
        List<Order> orders = orderDAO.getAll();
        int count = 0;
        for (Order order : orders) {
            if (status.equals(order.getStatus())) {
                count++;
            }
        }
        return count;
    }
}

