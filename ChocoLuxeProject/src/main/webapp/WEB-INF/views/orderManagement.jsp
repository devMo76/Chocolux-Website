<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Sample data - in real application this would come from a database
    List<Object[]> orders = new ArrayList<>();
    orders.add(new Object[]{"ORD-001", "John Doe", "2024-11-08", "$26.97", "delivered", 
            new String[]{"Dark Chocolate x2", "Milk Chocolate x1"}, "TRK-123456789"});
    orders.add(new Object[]{"ORD-002", "Jane Smith", "2024-11-09", "$15.99", "shipped", 
            new String[]{"Hazelnut Delight x1"}, "TRK-987654321"});
    orders.add(new Object[]{"ORD-003", "Bob Wilson", "2024-11-10", "$32.47", "pending", 
            new String[]{"White Chocolate x2", "Caramel Crunch x2"}, null});
    
    String filter = request.getParameter("filter");
    if (filter == null) filter = "all";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Order Management - CHOCOLUXE</title>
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
            max-width: 1000px;
            margin: 0 auto;
        }
        h1 {
            color: #6b4423;
            margin-bottom: 20px;
        }
        .filter-buttons {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        button {
            padding: 10px 15px;
            background-color: #d4a574;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button.active {
            background-color: #6b4423;
        }
        button:hover {
            background-color: #8b5a2b;
        }
        .order-card {
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            margin-bottom: 15px;
        }
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }
        .order-number {
            font-weight: bold;
            color: #6b4423;
            font-size: 16px;
        }
        .order-status {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 13px;
            color: white;
        }
        .status-pending {
            background-color: #ffc107;
        }
        .status-shipped {
            background-color: #17a2b8;
        }
        .status-delivered {
            background-color: #28a745;
        }
        .status-cancelled {
            background-color: #dc3545;
        }
        .order-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin: 15px 0;
        }
        .detail-item {
            padding: 10px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        .detail-label {
            font-size: 12px;
            color: #666;
            margin-bottom: 5px;
        }
        .detail-value {
            font-weight: bold;
            color: #6b4423;
        }
        .order-items {
            border-top: 1px solid #eee;
            padding-top: 15px;
            margin-top: 15px;
        }
        .item {
            display: flex;
            justify-content: space-between;
            padding: 8px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        .btn-small {
            padding: 8px 15px;
            background-color: #d4a574;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 13px;
        }
        .btn-cancel {
            background-color: #dc3545;
        }
        .btn-track {
            background-color: #6b4423;
        }

    </style>
</head>
<body>
<jsp:include page="staffNavbar.jsp" />
    
    <div class="container">
        <h1>CHOCOLUXE - Order Management</h1>

        <div class="filter-buttons">
            <button class="<%= filter.equals("all") ? "active" : "" %>" 
                    onclick="location.href='orderManagement?filter=all'">All Orders</button>
            <button class="<%= filter.equals("pending") ? "active" : "" %>" 
                    onclick="location.href='orderManagement?filter=pending'">Pending</button>
            <button class="<%= filter.equals("shipped") ? "active" : "" %>" 
                    onclick="location.href='orderManagement?filter=shipped'">Shipped</button>
            <button class="<%= filter.equals("delivered") ? "active" : "" %>" 
                    onclick="location.href='orderManagement?filter=delivered'">Delivered</button>
        </div>

        <div id="ordersContainer">
            <% for (Object[] order : orders) { 
                String status = (String) order[4];
                if (!filter.equals("all") && !filter.equals(status)) continue;
            %>
            <div class="order-card">
                <div class="order-header">
                    <div class="order-number"><%= order[0] %></div>
                    <div class="order-status status-<%= status %>"><%= status.toUpperCase() %></div>
                </div>
                <div class="order-details">
                    <div class="detail-item">
                        <div class="detail-label">Customer</div>
                        <div class="detail-value"><%= order[1] %></div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Order Date</div>
                        <div class="detail-value"><%= order[2] %></div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Total</div>
                        <div class="detail-value"><%= order[3] %></div>
                    </div>
                    <div class="detail-item">
                        <div class="detail-label">Tracking</div>
                        <div class="detail-value"><%= order[6] != null ? order[6] : "N/A" %></div>
                    </div>
                </div>
                <div class="order-items">
                    <strong style="color: #6b4423;">Items:</strong>
                    <% String[] items = (String[]) order[5]; 
                       for (String item : items) { %>
                    <div class="item">
                        <span><%= item %></span>
                    </div>
                    <% } %>
                </div>
                <div class="action-buttons">
                    <button class="btn-small btn-track" 
                            onclick="trackOrder('<%= order[0] %>')">Track</button>
                    <% if ("pending".equals(status)) { %>
                    <button class="btn-small btn-cancel" 
                            onclick="cancelOrder('<%= order[0] %>')">Cancel</button>
                    <% } %>
                </div>
            </div>
            <% } %>
        </div>
    </div>

    <script>
        function trackOrder(orderId) {
            alert("Tracking order " + orderId + ". Estimated delivery: 3-5 business days");
        }

        function cancelOrder(orderId) {
            if (confirm("Are you sure you want to cancel this order?")) {
              	alert("Order Cancelled");
            }
        }
    </script>
</body>
</html>