<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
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
        .mock-data-btn {
            background-color: #d4a574;
            margin-bottom: 10px;
        }
        .mock-data-btn:hover {
            background-color: #8b5a2b;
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
            <button type="button" class="mock-data-btn" onclick="fillMockData()">📋 Fill Mock Data</button>
            <form id="paymentForm" action="${pageContext.request.contextPath}/checkout/pay" method="POST">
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
                <select name="paymentMethod" required style="margin-bottom: 10px;">
                    <option value="">Select Payment Method</option>
                    <option value="CARD">Credit/Debit Card</option>
                    <option value="CASH">Cash on Delivery</option>
                </select>
                <input type="text" placeholder="Cardholder Name" name="cardName" required />
                <input type="text" placeholder="Card Number" name="cardNumber" maxlength="19" required />
                <div class="form-row">
                    <input type="text" placeholder="MM/YY" name="expiry" maxlength="5" required />
                    <input type="text" placeholder="CVV" name="cvv" maxlength="3" required />
                </div>

                <div class="order-summary">
                    <h3 style="color: #6b4423; font-size: 16px">Order Summary</h3>
                    <c:if test="${not empty cartItems}">
                        <c:forEach items="${cartItems}" var="item">
                            <div class="order-item">
                                <span>${item.product.name}</span>
                                <span>
                                    $<fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="" maxFractionDigits="2" /> x ${item.quantity}
                                </span>
                            </div>
                        </c:forEach>
                    </c:if>
                    <c:if test="${empty cartItems}">
                        <div class="order-item">
                            <span>No items in cart</span>
                        </div>
                    </c:if>
                    <div class="discount-section">
                        <div class="discount-input">
                            <input type="text" id="discountCode" placeholder="Discount Code" />
                            <button type="button" onclick="applyDiscount()" style="margin-top: 0">
                                Apply
                            </button>
                        </div>
                        <div id="discountMessage" style="margin-top: 5px; font-size: 13px"></div>
                    </div>

                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span id="subtotal">$<fmt:formatNumber value="${cartTotal}" type="currency" currencySymbol="" maxFractionDigits="2" /></span>
                    </div>
                    <div class="summary-row">
                        <span>Discount:</span>
                        <span id="discount">-$<span id="discountAmount">0.00</span></span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span>$5.00</span>
                    </div>
                    <div class="summary-row total">
                        <span>Total:</span>
                        <span id="total">$<fmt:formatNumber value="${cartTotal + 5}" type="currency" currencySymbol="" maxFractionDigits="2" /></span>
                    </div>

                    <input type="hidden" name="subtotal" value="${cartTotal}" />
                    <input type="hidden" name="discountAmount" id="hiddenDiscountAmount" value="0" />
                    <input type="hidden" name="total" id="hiddenTotal" value="${cartTotal + 5}" />
                    
                    <button type="submit">Complete Purchase</button>
                    <div class="success-message" id="successMessage">
                        Order placed successfully! Confirmation sent to your email.
                    </div>
                </div>
            </form>
        </div>
    </div>

    <script>
        const subtotalAmount = ${cartTotal != null ? cartTotal : 0};
        const shippingAmount = 5.00;

        function fillMockData() {
            document.querySelector('input[name="fullName"]').value = "John Doe";
            document.querySelector('input[name="email"]').value = "john.doe@example.com";
            document.querySelector('input[name="address"]').value = "123 Chocolate Lane";
            document.querySelector('input[name="city"]').value = "San Francisco";
            document.querySelector('input[name="state"]').value = "CA";
            document.querySelector('input[name="zip"]').value = "94102";
            document.querySelector('select[name="country"]').value = "USA";
            
            document.querySelector('select[name="paymentMethod"]').value = "CARD";
            document.querySelector('input[name="cardName"]').value = "John Doe";
            document.querySelector('input[name="cardNumber"]').value = "4532 1111 2222 3333";
            document.querySelector('input[name="expiry"]').value = "12/25";
            document.querySelector('input[name="cvv"]').value = "123";
        }

        function applyDiscount() {
            const code = document.getElementById("discountCode").value.trim();
            const messageEl = document.getElementById("discountMessage");
            let discountAmount = 0;

            if (code === "SAVE10") {
                discountAmount = subtotalAmount * 0.1;
                messageEl.textContent = "✓ 10% discount applied!";
            } else if (code === "SAVE20") {
                discountAmount = subtotalAmount * 0.2;
                messageEl.textContent = "✓ 20% discount applied!";
            } else {
                messageEl.textContent = "Invalid discount code";
                discountAmount = 0;
            }

            const newTotal = subtotalAmount + shippingAmount - discountAmount;
            document.getElementById("discountAmount").textContent = discountAmount.toFixed(2);
            document.getElementById("total").textContent = "$" + newTotal.toFixed(2);
            document.getElementById("hiddenDiscountAmount").value = discountAmount;
            document.getElementById("hiddenTotal").value = newTotal;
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