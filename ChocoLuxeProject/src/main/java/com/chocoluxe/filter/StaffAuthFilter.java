package com.chocoluxe.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Filter to protect staff/admin-only routes.
 * Redirects to staff login if staff is not authenticated.
 */
@WebFilter(urlPatterns = {"/dashboard", "/reports", "/orderManagement"})
public class StaffAuthFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // No initialization needed
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                        FilterChain chain) throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        boolean isLoggedIn = (session != null && session.getAttribute("staffId") != null);
        
        if (!isLoggedIn) {
            // Redirect to staff login page
            String contextPath = httpRequest.getContextPath();
            httpResponse.sendRedirect(contextPath + "/staffAuth");
            return;
        }
        
        // Staff is logged in, continue with request
        chain.doFilter(request, response);
    }
    
    @Override
    public void destroy() {
        // No cleanup needed
    }
}

