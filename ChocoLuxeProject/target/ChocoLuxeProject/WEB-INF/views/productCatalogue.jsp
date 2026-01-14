<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Catalog - CHOCOLUXE</title>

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
            text-align: center;
            color: #6b4423;
            margin-bottom: 20px;
        }

        /* Search Bar */
        .search-bar {
            margin-bottom: 20px;
        }
        .search-bar form {
            display: flex;
            gap: 10px;
        }
        input[type="text"] {
            flex: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        button {
            padding: 10px 20px;
            background-color: #6b4423;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #4a2f17;
        }

        /* Product Cards */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            gap: 20px;
        }
        .product-card {
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }
        .product-image img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }
        .product-info {
            padding: 15px;
        }
        .product-name {
            font-weight: bold;
            color: #6b4423;
            margin-bottom: 8px;
        }
        .product-price {
            color: #d4a574;
            font-size: 18px;
            margin-bottom: 8px;
        }
        .product-description {
            font-size: 13px;
            color: #666;
            margin-bottom: 10px;
        }
        .add-to-cart-btn {
            width: 100%;
            padding: 8px;
            background-color: #d4a574;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            margin-top: 10px;
        }
        .add-to-cart-btn:hover {
            background-color: #b97c3c;
        }
    </style>
</head>
<body>

<!-- Navigation -->
<jsp:include page="navbar.jsp" />

<div class="container">
    <h1>CHOCOLUXE - Product Catalog</h1>

    <!-- Search Bar -->
    <div class="search-bar">
        <form method="get" action="${pageContext.request.contextPath}/productCatalogue">
            <input type="text" id="searchInput" name="search"
                   placeholder="Search chocolates..."
                   value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>">
            <button type="submit">Search</button>
        </form>
    </div>

    <!-- Product Grid -->
    <div class="products-grid">

        <%
            class Product {
                int id;
                String name;
                double price;
                String description;
                String image;

                Product(int id, String name, double price, String description, String image) {
                    this.id = id;
                    this.name = name;
                    this.price = price;
                    this.description = description;
                    this.image = image;
                }
            }

            List<Product> products = Arrays.asList(
                new Product(1, "Dark Chocolate", 5.99, "Rich 70% dark chocolate",
                        "resources/images/productCatalogue/darkChoco.jpg"),
                new Product(2, "Milk Chocolate", 4.99, "Smooth creamy milk chocolate",
                        "resources/images/productCatalogue/milkChoco.jpg"),
                new Product(3, "White Chocolate", 4.49, "Sweet white chocolate",
                        "resources/images/productCatalogue/whiteChoco.webp"),
                new Product(4, "Hazelnut Delight", 6.99, "Chocolate with hazelnut filling",
                        "resources/images/productCatalogue/hazelnutChoco.jpeg"),
                new Product(5, "Caramel Crunch", 5.49, "Chocolate with caramel and nuts",
                        "resources/images/productCatalogue/cruncyCaramelChoco.jpeg"),
                new Product(6, "Mint Chocolate", 5.29, "Cool minty chocolate",
                        "resources/images/productCatalogue/mintChoco.jpg")
            );

            String searchQuery = request.getParameter("search");
            List<Product> filtered = new ArrayList<>();

            for (Product p : products) {
                if (searchQuery == null || searchQuery.trim().isEmpty()
                        || p.name.toLowerCase().contains(searchQuery.toLowerCase())
                        || p.description.toLowerCase().contains(searchQuery.toLowerCase())) {
                    filtered.add(p);
                }
            }

            for (Product p : filtered) {
        %>

        <div class="product-card">
            <div class="product-image">
                <img src="${pageContext.request.contextPath}/<%= p.image %>" alt="<%= p.name %>">
            </div>
            <div class="product-info">
                <div class="product-name"><%= p.name %></div>
                <div class="product-price">$<%= String.format("%.2f", p.price) %></div>
                <div class="product-description"><%= p.description %></div>

                <form method="post" action="${pageContext.request.contextPath}/cart/add">
                    <input type="hidden" name="productId" value="<%= p.id %>"/>
                    <input type="hidden" name="quantity" value="1"/>
                    <button type="submit" class="add-to-cart-btn">Add to Cart</button>
                </form>
            </div>
        </div>

        <% } %>

    </div>
</div>

</body>
</html>