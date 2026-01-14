<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Reporting & Management - CHOCOLUXE</title>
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
      .powered {
        text-align: center;
        color: #8b5a2b;
        font-size: 14px;
        letter-spacing: 1px;
        font-weight: bold;
        text-transform: uppercase;
        margin-bottom: 8px;
      }
      .container {
        max-width: 1200px;
        margin: 0 auto;
      }
      h1 {
        color: #6b4423;
        margin-bottom: 25px;
        text-align: center;
      }
      .dashboard-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
      }
      .stat-card {
        background: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        border-left: 4px solid #6b4423;
      }
      .stat-label {
        font-size: 13px;
        color: #666;
        margin-bottom: 8px;
      }
      .stat-value {
        font-size: 32px;
        font-weight: bold;
        color: #6b4423;
      }
      .stat-change {
        font-size: 12px;
        color: #28a745;
        margin-top: 5px;
      }
      .section {
        background: white;
        padding: 25px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        margin-bottom: 20px;
      }
      h2 {
        color: #6b4423;
        margin-bottom: 20px;
        font-size: 20px;
      }
      table {
        width: 100%;
        border-collapse: collapse;
      }
      th,
      td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #eee;
      }
      th {
        background-color: #f9f9f9;
        color: #6b4423;
        font-weight: bold;
      }
      tr:hover {
        background-color: #f9f9f9;
      }
      .product-name {
        color: #6b4423;
        font-weight: 500;
      }
      .chart-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
        gap: 20px;
        margin-top: 20px;
      }
      .chart {
        background: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
      }
      .bar-chart {
        display: flex;
        align-items: flex-end;
        gap: 15px;
        height: 200px;
        margin-top: 15px;
      }
      .bar {
        flex: 1;
        background: linear-gradient(to top, #d4a574, #8b5a2b);
        display: flex;
        align-items: flex-end;
        justify-content: center;
        color: white;
        font-weight: bold;
        border-radius: 4px 4px 0 0;
      }
      .controls {
        display: flex;
        gap: 10px;
        margin-bottom: 20px;
      }
      button {
        padding: 10px 15px;
        background-color: #6b4423;
        color: white;
        border: none;
        border-radius: 4px;
        cursor: pointer;
      }
      button:hover {
        background-color: #4a2f17;
      }
      .inventory-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 0;
        border-bottom: 1px solid #eee;
      }
      .stock-bar {
        width: 100px;
        height: 20px;
        background-color: #eee;
        border-radius: 10px;
        overflow: hidden;
      }
      .stock-fill {
        height: 100%;
        background: linear-gradient(to right, #d4a574, #8b5a2b);
      }
      .low-stock {
        background: linear-gradient(to right, #dc3545, #a02830);
      }

      /* Responsive */
      @media (max-width: 768px) {
        .nav-links {
          display: none;
        }
        .navbar {
          flex-direction: column;
          align-items: flex-start;
        }
        .nav-btn {
          align-self: flex-end;
        }
      }
    </style>
  </head>
  <body>
    <jsp:include page="staffNavbar.jsp" />

    <div class="powered">Powered by AI</div>
    <div class="container">
      <h1>CHOCOLUXE - Admin Reporting & Management</h1>

      <div class="dashboard-grid">
        <div class="stat-card">
          <div class="stat-label">Total Sales</div>
          <div class="stat-value">$12,450</div>
          <div class="stat-change">↑ 15% this month</div>
        </div>
        <div class="stat-card">
          <div class="stat-label">Total Orders</div>
          <div class="stat-value">245</div>
          <div class="stat-change">↑ 8 orders today</div>
        </div>
        <div class="stat-card">
          <div class="stat-label">Active Customers</div>
          <div class="stat-value">1,823</div>
          <div class="stat-change">↑ 45 new customers</div>
        </div>
        <div class="stat-card">
          <div class="stat-label">Avg Order Value</div>
          <div class="stat-value">$50.82</div>
          <div class="stat-change">↑ 3% vs last month</div>
        </div>
      </div>

      <div class="section">
        <h2>Sales Report</h2>
        <div class="controls">
          <button onclick="generateReport('monthly')">Monthly Report</button>
          <button onclick="generateReport('quarterly')">
            Quarterly Report
          </button>
          <button onclick="generateReport('annual')">Annual Report</button>
        </div>
        <div class="chart-container">
          <div class="chart">
            <h3 style="color: #6b4423; margin-bottom: 10px">Sales by Month</h3>
            <div class="bar-chart">
              <div class="bar" style="height: 60%">$3k</div>
              <div class="bar" style="height: 75%">$3.7k</div>
              <div class="bar" style="height: 85%">$4.2k</div>
              <div class="bar" style="height: 95%">$4.7k</div>
            </div>
          </div>
          <div class="chart">
            <h3 style="color: #6b4423; margin-bottom: 10px">
              Top Selling Products
            </h3>
            <table style="margin-top: 15px">
              <tbody>
                <tr>
                  <td>Dark Chocolate</td>
                  <td
                    style="text-align: right; color: #6b4423; font-weight: bold"
                  >
                    342 units
                  </td>
                </tr>
                <tr>
                  <td>Milk Chocolate</td>
                  <td
                    style="text-align: right; color: #6b4423; font-weight: bold"
                  >
                    287 units
                  </td>
                </tr>
                <tr>
                  <td>Hazelnut Delight</td>
                  <td
                    style="text-align: right; color: #6b4423; font-weight: bold"
                  >
                    195 units
                  </td>
                </tr>
                <tr>
                  <td>Caramel Crunch</td>
                  <td
                    style="text-align: right; color: #6b4423; font-weight: bold"
                  >
                    156 units
                  </td>
                </tr>
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <div class="section">
        <h2>Product Inventory Management</h2>
        <div id="inventoryList"></div>
      </div>

      <div class="section">
        <h2>Order Statistics</h2>
        <table>
          <thead>
            <tr>
              <th>Order ID</th>
              <th>Customer</th>
              <th>Amount</th>
              <th>Date</th>
              <th>Status</th>
            </tr>
          </thead>
          <tbody id="ordersTable"></tbody>
        </table>
      </div>
    </div>

    <script>
      const inventory = [
        { name: "Dark Chocolate", stock: 450, capacity: 500 },
        { name: "Milk Chocolate", stock: 320, capacity: 500 },
        { name: "White Chocolate", stock: 280, capacity: 500 },
        { name: "Hazelnut Delight", stock: 150, capacity: 300 },
        { name: "Caramel Crunch", stock: 45, capacity: 300 },
      ];

      const orders = [
        {
          id: "ORD-001",
          customer: "John Doe",
          amount: "$26.97",
          date: "2024-11-08",
          status: "Delivered",
        },
        {
          id: "ORD-002",
          customer: "Jane Smith",
          amount: "$15.99",
          date: "2024-11-09",
          status: "Shipped",
        },
        {
          id: "ORD-003",
          customer: "Bob Wilson",
          amount: "$32.47",
          date: "2024-11-10",
          status: "Pending",
        },
        {
          id: "ORD-004",
          customer: "Alice Brown",
          amount: "$45.50",
          date: "2024-11-09",
          status: "Delivered",
        },
      ];

      function displayInventory() {
        const list = document.getElementById("inventoryList");
        if (!list) {
          console.error("inventoryList element not found");
          return;
        }
        list.innerHTML = "";
        inventory.forEach((item) => {
          const percentage = (item.stock / item.capacity) * 100;
          const isLowStock = percentage < 30;
          const html = 
                    '<div class="inventory-item">' +
                        '<div style="flex: 1;">' +
                            '<div class="product-name">' + item.name + '</div>' +
                            '<div style="font-size: 13px; color: #666; margin-top: 5px;">' + 
                              item.stock + ' / ' + item.capacity + ' units</div>' +
                        '</div>' +
                        '<div class="stock-bar">' +
                            '<div class="stock-fill ' + (isLowStock ? "low-stock" : "") + 
                            '" style="width: ' + percentage + '%;"></div>' +
                        '</div>' +
                    '</div>';
          list.innerHTML += html;
        });
      }

      function displayOrders() {
        const table = document.getElementById("ordersTable");
        if (!table) {
          console.error("ordersTable element not found");
          return;
        }
        table.innerHTML = "";
        orders.forEach((order) => {
          const row = 
                    '<tr>' +
                        '<td>' + order.id + '</td>' +
                        '<td>' + order.customer + '</td>' +
                        '<td>' + order.amount + '</td>' +
                        '<td>' + order.date + '</td>' +
                        '<td><strong style="color: #6b4423;">' + order.status + '</strong></td>' +
                    '</tr>';
          table.innerHTML += row;
        });
      }

      function generateReport(type) {
        alert(
          "Generating " +
            type +
            " report...\nReport will be emailed to admin@chocoluxe.com"
        );
      }

      // Run immediately
      displayInventory();
      displayOrders();
    </script>
  </body>
</html>