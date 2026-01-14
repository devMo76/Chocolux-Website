<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Track Order - CHOCOLUXE</title>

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
        }

        h1 {
            color: #6b4423;
            text-align: center;
            margin-bottom: 30px;
        }

        .order-card {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
            margin-bottom: 20px;
        }

        .order-number {
            font-size: 18px;
            font-weight: bold;
            color: #6b4423;
        }

        .order-date {
            color: #666;
            font-size: 14px;
        }

        .order-status {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 14px;
            font-weight: bold;
        }

        .status-processing {
            background-color: #fff3cd;
            color: #856404;
        }

        .status-shipped {
            background-color: #cfe2ff;
            color: #084298;
        }

        .status-delivered {
            background-color: #d1e7dd;
            color: #0f5132;
        }

        /* Progress Timeline */
        .timeline {
            position: relative;
            margin: 30px 0;
            padding-left: 50px;
        }

        .timeline-item {
            position: relative;
            padding-bottom: 30px;
        }

        .timeline-item:last-child {
            padding-bottom: 0;
        }

        .timeline-dot {
            position: absolute;
            left: -35px;
            width: 20px;
            height: 20px;
            border-radius: 50%;
            background-color: #d4a574;
            border: 3px solid white;
            box-shadow: 0 0 0 2px #d4a574;
        }

        .timeline-dot.active {
            background-color: #6b4423;
            box-shadow: 0 0 0 2px #6b4423;
        }

        .timeline-line {
            position: absolute;
            left: -26px;
            top: 20px;
            width: 2px;
            height: calc(100% - 20px);
            background-color: #d4a574;
        }

        .timeline-content {
            margin-left: 10px;
        }

        .timeline-title {
            font-weight: bold;
            color: #6b4423;
            margin-bottom: 3px;
        }

        .timeline-date {
            font-size: 13px;
            color: #999;
            margin-bottom: 5px;
        }

        .timeline-description {
            font-size: 14px;
            color: #666;
        }

        /* Order Items */
        .order-items {
            margin-top: 20px;
        }

        .section-title {
            font-size: 16px;
            font-weight: bold;
            color: #6b4423;
            margin-bottom: 15px;
            padding-bottom: 10px;
            border-bottom: 1px solid #eee;
        }

        .item-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f5f5f5;
        }

        .item-info {
            flex: 1;
        }

        .item-name {
            font-weight: 500;
            color: #6b4423;
            margin-bottom: 3px;
        }

        .item-quantity {
            font-size: 13px;
            color: #666;
        }

        .item-price {
            font-weight: bold;
            color: #d4a574;
        }

        /* Order Summary */
        .order-summary {
            margin-top: 20px;
            padding-top: 15px;
            border-top: 2px solid #eee;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin: 8px 0;
            font-size: 14px;
        }

        .summary-total {
            font-size: 18px;
            font-weight: bold;
            color: #6b4423;
            margin-top: 10px;
            padding-top: 10px;
            border-top: 1px solid #eee;
        }

        .shipping-address {
            background-color: #faf6f3;
            padding: 15px;
            border-radius: 6px;
            margin-top: 20px;
        }

        .address-title {
            font-weight: bold;
            color: #6b4423;
            margin-bottom: 8px;
        }

        .address-text {
            color: #666;
            line-height: 1.6;
            font-size: 14px;
        }
    </style>
</head>

<body>
    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp" />

    <div class="container">
        <h1>Track Your Order</h1>

        <!-- Order 1 - Delivered -->
        <div class="order-card">
            <div class="order-header">
                <div>
                    <div class="order-number">Order #ORD-2024-001</div>
                    <div class="order-date">Placed on November 15, 2024</div>
                </div>
                <span class="order-status status-delivered">Delivered</span>
            </div>

            <div class="timeline">
                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Order Placed</div>
                        <div class="timeline-date">November 15, 2024 - 10:30 AM</div>
                        <div class="timeline-description">Your order has been received and is being processed.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Processing</div>
                        <div class="timeline-date">November 15, 2024 - 2:15 PM</div>
                        <div class="timeline-description">Your items are being prepared for shipment.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Shipped</div>
                        <div class="timeline-date">November 16, 2024 - 9:00 AM</div>
                        <div class="timeline-description">Package is on its way. Tracking: CHX123456789</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Delivered</div>
                        <div class="timeline-date">November 18, 2024 - 3:45 PM</div>
                        <div class="timeline-description">Package delivered successfully. Signed by recipient.</div>
                    </div>
                </div>
            </div>

            <div class="order-items">
                <div class="section-title">Order Items</div>
                
                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">Dark Chocolate</div>
                        <div class="item-quantity">Quantity: 2</div>
                    </div>
                    <div class="item-price">$11.98</div>
                </div>

                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">Hazelnut Delight</div>
                        <div class="item-quantity">Quantity: 1</div>
                    </div>
                    <div class="item-price">$6.99</div>
                </div>

                <div class="order-summary">
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span>$18.97</span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span>$5.00</span>
                    </div>
                    <div class="summary-row">
                        <span>Tax:</span>
                        <span>$1.90</span>
                    </div>
                    <div class="summary-row summary-total">
                        <span>Total:</span>
                        <span>$25.87</span>
                    </div>
                </div>
            </div>

            <div class="shipping-address">
                <div class="address-title">Shipping Address</div>
                <div class="address-text">
                    John Doe<br>
                    123 Chocolate Lane<br>
                    Sweet City, SC 12345<br>
                    United States
                </div>
            </div>
        </div>

        <!-- Order 2 - Shipped -->
        <div class="order-card">
            <div class="order-header">
                <div>
                    <div class="order-number">Order #ORD-2024-002</div>
                    <div class="order-date">Placed on November 28, 2024</div>
                </div>
                <span class="order-status status-shipped">Shipped</span>
            </div>

            <div class="timeline">
                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Order Placed</div>
                        <div class="timeline-date">November 28, 2024 - 11:20 AM</div>
                        <div class="timeline-description">Your order has been received and is being processed.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Processing</div>
                        <div class="timeline-date">November 28, 2024 - 4:30 PM</div>
                        <div class="timeline-description">Your items are being prepared for shipment.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Shipped</div>
                        <div class="timeline-date">November 29, 2024 - 8:30 AM</div>
                        <div class="timeline-description">Package is on its way. Tracking: CHX987654321</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Out for Delivery</div>
                        <div class="timeline-date">Expected: December 1, 2024</div>
                        <div class="timeline-description">Your package will arrive soon.</div>
                    </div>
                </div>
            </div>

            <div class="order-items">
                <div class="section-title">Order Items</div>
                
                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">Milk Chocolate</div>
                        <div class="item-quantity">Quantity: 3</div>
                    </div>
                    <div class="item-price">$14.97</div>
                </div>

                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">White Chocolate</div>
                        <div class="item-quantity">Quantity: 2</div>
                    </div>
                    <div class="item-price">$8.98</div>
                </div>

                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">Caramel Crunch</div>
                        <div class="item-quantity">Quantity: 1</div>
                    </div>
                    <div class="item-price">$5.49</div>
                </div>

                <div class="order-summary">
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span>$29.44</span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span>$5.00</span>
                    </div>
                    <div class="summary-row">
                        <span>Tax:</span>
                        <span>$2.94</span>
                    </div>
                    <div class="summary-row summary-total">
                        <span>Total:</span>
                        <span>$37.38</span>
                    </div>
                </div>
            </div>

            <div class="shipping-address">
                <div class="address-title">Shipping Address</div>
                <div class="address-text">
                    John Doe<br>
                    123 Chocolate Lane<br>
                    Sweet City, SC 12345<br>
                    United States
                </div>
            </div>
        </div>

        <!-- Order 3 - Processing -->
        <div class="order-card">
            <div class="order-header">
                <div>
                    <div class="order-number">Order #ORD-2024-003</div>
                    <div class="order-date">Placed on December 3, 2024</div>
                </div>
                <span class="order-status status-processing">Processing</span>
            </div>

            <div class="timeline">
                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Order Placed</div>
                        <div class="timeline-date">December 3, 2024 - 2:15 PM</div>
                        <div class="timeline-description">Your order has been received and is being processed.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot active"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Processing</div>
                        <div class="timeline-date">December 3, 2024 - 5:00 PM</div>
                        <div class="timeline-description">Your items are being prepared for shipment.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot"></div>
                    <div class="timeline-line"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Shipping</div>
                        <div class="timeline-date">Expected: December 4, 2024</div>
                        <div class="timeline-description">Your order will be shipped soon.</div>
                    </div>
                </div>

                <div class="timeline-item">
                    <div class="timeline-dot"></div>
                    <div class="timeline-content">
                        <div class="timeline-title">Delivery</div>
                        <div class="timeline-date">Expected: December 6, 2024</div>
                        <div class="timeline-description">Estimated delivery date.</div>
                    </div>
                </div>
            </div>

            <div class="order-items">
                <div class="section-title">Order Items</div>
                
                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">Mint Chocolate</div>
                        <div class="item-quantity">Quantity: 4</div>
                    </div>
                    <div class="item-price">$21.16</div>
                </div>

                <div class="item-row">
                    <div class="item-info">
                        <div class="item-name">Dark Chocolate</div>
                        <div class="item-quantity">Quantity: 1</div>
                    </div>
                    <div class="item-price">$5.99</div>
                </div>

                <div class="order-summary">
                    <div class="summary-row">
                        <span>Subtotal:</span>
                        <span>$27.15</span>
                    </div>
                    <div class="summary-row">
                        <span>Shipping:</span>
                        <span>$5.00</span>
                    </div>
                    <div class="summary-row">
                        <span>Tax:</span>
                        <span>$2.72</span>
                    </div>
                    <div class="summary-row summary-total">
                        <span>Total:</span>
                        <span>$34.87</span>
                    </div>
                </div>
            </div>

            <div class="shipping-address">
                <div class="address-title">Shipping Address</div>
                <div class="address-text">
                    John Doe<br>
                    123 Chocolate Lane<br>
                    Sweet City, SC 12345<br>
                    United States
                </div>
            </div>
        </div>
    </div>

</body>
</html>