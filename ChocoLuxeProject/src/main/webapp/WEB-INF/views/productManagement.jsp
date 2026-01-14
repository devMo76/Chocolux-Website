<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Product Management Module - CHOCOLUXE</title>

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
        color: #333;
      }

      .container {
        max-width: 900px;
        margin: 0 auto;
        background: white;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
      }
      h1 {
        color: #6b4423;
        text-align: center;
        margin-bottom: 25px;
      }

      .product-form {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        margin-bottom: 25px;
        background: #faf6f3;
        padding: 15px;
        border-radius: 8px;
      }

      input, select {
        flex: 1;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 4px;
      }

      button {
        background-color: #6b4423;
        color: white;
        border: none;
        border-radius: 5px;
        padding: 10px 15px;
        cursor: pointer;
        font-weight: bold;
        transition: background 0.3s;
      }
      button:hover {
        background-color: #4a2f17;
      }

      table {
        width: 100%;
        border-collapse: collapse;
      }
      th, td {
        padding: 12px;
        text-align: left;
        border-bottom: 1px solid #eee;
      }
      th {
        background-color: #f9f9f9;
        color: #6b4423;
      }
      tr:hover {
        background-color: #f9f9f9;
      }

      .action-btn {
        padding: 5px 10px;
        border-radius: 4px;
        margin-right: 5px;
      }
      .edit-btn {
        background-color: #d4a574;
        color: #fff;
      }
      .edit-btn:hover {
        background-color: #b97c3c;
      }
      .delete-btn {
        background-color: #dc3545;
        color: white;
      }
      .delete-btn:hover {
        background-color: #a02830;
      }
    </style>
</head>

<body>

    <!-- Include navbar -->
    <jsp:include page="staffNavbar.jsp" />

    <div class="container">

      <h1>Product Management Module</h1>

      <!-- Add/Edit Product Form -->
      <div class="product-form">
        <input type="hidden" id="productId" />
        <input type="text" id="productName" placeholder="Product Name" />
        <input type="number" id="productPrice" placeholder="Price (USD)" />
        <select id="productCategory">
          <option value="">Select Category</option>
          <option value="Dark">Dark Chocolate</option>
          <option value="Milk">Milk Chocolate</option>
          <option value="White">White Chocolate</option>
          <option value="Premium">Premium Collection</option>
        </select>
        <button onclick="saveProduct()">Add Product</button>
      </div>

      <!-- Product List -->
      <table id="productTable">
        <thead>
          <tr>
            <th>ID</th>
            <th>Product</th>
            <th>Price</th>
            <th>Category</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody></tbody>
      </table>
    </div>

    <script>
      // Dummy product data
      var products = [
        { id: 1, name: "Dark Chocolate", price: 5.99, category: "Dark" },
        { id: 2, name: "Milk Chocolate", price: 4.99, category: "Milk" },
        { id: 3, name: "White Chocolate", price: 4.49, category: "White" },
        { id: 4, name: "Hazelnut Delight", price: 6.99, category: "Premium" },
        { id: 5, name: "Caramel Crunch", price: 5.49, category: "Premium" },
        { id: 6, name: "Mint Chocolate", price: 5.29, category: "Dark" }
      ];

      function renderTable() {
        var tbody = document.querySelector("#productTable tbody");
        if (!tbody) {
          console.error("Table tbody not found");
          return;
        }
        tbody.innerHTML = "";

        for (var i = 0; i < products.length; i++) {
          var p = products[i];
          var tr = document.createElement("tr");
          tr.innerHTML = 
            "<td>" + p.id + "</td>" +
            "<td>" + p.name + "</td>" +
            "<td>$" + p.price.toFixed(2) + "</td>" +
            "<td>" + p.category + "</td>" +
            "<td>" +
              '<button class="action-btn edit-btn" onclick="editProduct(' + p.id + ')">Edit</button>' +
              '<button class="action-btn delete-btn" onclick="deleteProduct(' + p.id + ')">Delete</button>' +
            "</td>";
          tbody.appendChild(tr);
        }
      }

      function saveProduct() {
        var id = document.getElementById("productId").value;
        var name = document.getElementById("productName").value.trim();
        var price = parseFloat(document.getElementById("productPrice").value);
        var category = document.getElementById("productCategory").value;

        if (!name || !price || !category) {
          alert("Please fill in all fields");
          return;
        }

        if (id) {
          var product = null;
          for (var i = 0; i < products.length; i++) {
            if (products[i].id == id) {
              product = products[i];
              break;
            }
          }
          if (product) {
            product.name = name;
            product.price = price;
            product.category = category;
            alert("Product updated successfully!");
          }
        } else {
          var newId = products.length ? products[products.length - 1].id + 1 : 1;
          products.push({ id: newId, name: name, price: price, category: category });
          alert("Product added successfully!");
        }

        clearForm();
        renderTable();
      }

      function editProduct(id) {
        var product = null;
        for (var i = 0; i < products.length; i++) {
          if (products[i].id === id) {
            product = products[i];
            break;
          }
        }
        if (product) {
          document.getElementById("productId").value = product.id;
          document.getElementById("productName").value = product.name;
          document.getElementById("productPrice").value = product.price;
          document.getElementById("productCategory").value = product.category;
        }
      }

      function deleteProduct(id) {
        if (confirm("Are you sure you want to delete this product?")) {
          var newProducts = [];
          for (var i = 0; i < products.length; i++) {
            if (products[i].id !== id) {
              newProducts.push(products[i]);
            }
          }
          products = newProducts;
          renderTable();
        }
      }

      function clearForm() {
        document.getElementById("productId").value = "";
        document.getElementById("productName").value = "";
        document.getElementById("productPrice").value = "";
        document.getElementById("productCategory").value = "";
      }

      // Initialize table on load
      renderTable();
    </script>

</body>
</html>