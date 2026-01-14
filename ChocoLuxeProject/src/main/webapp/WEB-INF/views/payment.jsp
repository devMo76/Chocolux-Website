<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Get cart items from session
    java.util.List<String> cartItems = (java.util.List<String>) session.getAttribute("cartItems");
    Double subtotal = (Double) session.getAttribute("subtotal");
    if (cartItems == null) {
        cartItems = new java.util.ArrayList<>();
        cartItems.add("Dark Chocolate x 2");
        cartItems.add("Milk Chocolate x 1");
        session.setAttribute("cartItems", cartItems);
    }
    if (subtotal == null) {
        subtotal = 16.97;
        session.setAttribute("subtotal", subtotal);
    }
    
    String shipping = "5.00";
    String discount = request.getParameter("discount");
    Double discountAmount = 0.0;
    Double total = subtotal + 5.0;
    
    if (discount != null) {
        if ("SAVE10".equals(discount)) {
            discountAmount = subtotal * 0.1;
        } else if ("SAVE20".equals(discount)) {
            discountAmount = subtotal * 0.2;
        }
        total = subtotal + 5.0 - discountAmount;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Checkout & Payment - CHOCOLUXE</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 900px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        @media (max-width: 768px) {
            .container {
                grid-template-columns: 1fr;
            }
        }
        .section {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        h2 {
            color: #6b4423;
            margin-bottom: 15px;
            font-size: 18px;
        }
        input,
        select {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }
        .form-row input {
            margin: 0;
        }
        .order-item {
            display: flex;
            justify-content: space-between;
            padding: 10px 0;
            border-bottom: 1px solid #eee;
        }
        .order-summary {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 2px solid #eee;
        }
        .summary-row {
            display: flex;
            justify-content: space-between;
            margin: 8px 0;
        }
        .total {
            font-weight: bold;
            color: #6b4423;
            font-size: 18px;
        }
        .discount-section {
            margin: 15px 0;
            padding: 10px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        .discount-input {
            display: flex;
            gap: 10px;
        }
        .discount-input input {
            flex: 1;
            margin: 0;
        }
        .discount-input button {
            flex: 0.3;
        }
        button {
            width: 100%;
            padding: 12px;
            background-color: #6b4423;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 15px;
            font-size: 16px;
        }
        button:hover {
            background-color: #4a2f17;
        }
        .success-message {
            display: none;
            background-color: #d4edda;
            color: #155724;
            padding: 15px;
            border-radius: 4px;
            margin-top: 15px;
        }
        
    </style>
</head>
<body>
<jsp:include page="navbar.jsp" />
    
    <div class="container">
        <div class="section">
            <h2>Shipping Address</h2>
            <form id="paymentForm" action="processPayment.jsp" method="POST">
                <input type="text" placeholder="Full Name" name="fullName" required />
                <input type="email" placeholder="Email" name="email" required />
                <input type="text" placeholder="Street Address" name="address" required />
                <div class="form-row">
                    <input type="text" placeholder="City" name="city" required />
                    <input type="text" placeholder="State" name="state" required />
                </div>
                <div class="form-row">
                    <input type="text" placeholder="ZIP Code" name="zip" required />
                    <select name="country" required>
                        <option value="">Select Country</option>
                        <option value="USA">USA</option>
                        <option value="Canada">Canada</option>
                        <option value="UK">UK</option>
                    </select>
                </div>
        </div>

        <div class="section">
            <h2>Payment Information</h2>
                <input type="text" placeholder="Cardholder Name" name="cardName" required />
                <input type="text" placeholder="Card Number" name="cardNumber" maxlength="19" required />
                <div class="form-row">
                    <input type="text" placeholder="MM/YY" name="expiry" maxlength="5" required />
                    <input type="text" placeholder="CVV" name="cvv" maxlength="3" required />
                </div>

                <div class="order-summary">
                    <h3 style="color: #6b4423; font-size: 16px">Order Summary</h3>
                    <% for (String item : cartItems) { 
                        String[] parts = item.split(" x ");
                        if (parts.length == 2) { %>
                    <div class="order-item">
                        <span><%= parts[0] %> x <%= parts[1] %></span>
                        <span>
                            <% if (item.contains("Dark Chocolate")) { %>
                                $11.98
                            <% } else if (item.contains("Milk Chocolate")) { %>
                                $4.99
                            <% } else { %>
                                $0.00
                            <% } %>
                        </span>
                    </div>
                    <% } } %>

                    <div class="discount-section">
                        <div class="discount-input">
                            <input type="text" id="discountCode" placeholder="Discount Code" 
                                   value="<%= discount != null ? discount : "" %>" />
                            <button type="button" onclick="applyDiscount()" style="margin-top: 0">
                                Apply
                            </button>
                        </div>
                        <div id="discountMessage" style="margin-top: 5px; font-size: 13px">
                            <% if (discount != null && discountAmount > 0) { %>
                                Discount applied!
                            <% } %>
                        </div>
                    </div>

                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span id="subtotal">$<%= String.format("%.2f", subtotal) %></span>
                    </div>
                    <div class="summary-row">
                        <span>Discount:</span>
                        <span id="discount">-$<%= String.format("%.2f", discountAmount) %></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span>$<%= shipping %></span>
                    </div>
                    <div class="summary-row total">
                        <span>Total:</span>
                        <span id="total">$<%= String.format("%.2f", total) %></span>
                    </div>

                    <input type="hidden" name="subtotal" value="<%= subtotal %>" />
                    <input type="hidden" name="discountAmount" value="<%= discountAmount %>" />
                    <input type="hidden" name="total" value="<%= total %>" />
                    
                    <button type="submit">Complete Purchase</button>
                    <div class="success-message" id="successMessage">
                        Order placed successfully! Confirmation sent to your email.
                    </div>
                </div>
            </form>
        </div>
    </div>

    <script>
        function applyDiscount() {
            const code = document.getElementById("discountCode").value;
            window.location.href = "payment.jsp?discount=" + encodeURIComponent(code);
        }

        // Form validation
        document.getElementById("paymentForm").addEventListener("submit", function(e) {
            const cardNumber = document.querySelector('input[name="cardNumber"]').value;
            const expiry = document.querySelector('input[name="expiry"]').value;
            const cvv = document.querySelector('input[name="cvv"]').value;
            
            // Basic validation
            if (cardNumber.replace(/\s/g, '').length !== 16) {
                e.preventDefault();
                alert("Please enter a valid 16-digit card number");
                return;
            }
            
            if (!/^\d{2}\/\d{2}$/.test(expiry)) {
                e.preventDefault();
                alert("Please enter expiry date in MM/YY format");
                return;
            }
            
            if (!/^\d{3}$/.test(cvv)) {
                e.preventDefault();
                alert("Please enter a valid 3-digit CVV");
                return;
            }
        });
    </script>
</body>
</html>