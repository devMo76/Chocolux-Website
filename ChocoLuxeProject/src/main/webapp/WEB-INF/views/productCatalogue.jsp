<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product Catalog - CHOCOLUXE</title>
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Lato:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        :root {
            --primary-brown: #6b4423;
            --primary-brown-dark: #4a2f17;
            --accent-gold: #d4a574;
            --accent-gold-dark: #b97c3c;
            --bg-cream: #faf6f3;
            --bg-light: #f5f5f5;
            --text-dark: #333;
            --text-muted: #666;
            --shadow-soft: 0 4px 15px rgba(107, 68, 35, 0.1);
            --shadow-hover: 0 8px 25px rgba(107, 68, 35, 0.2);
            --transition-smooth: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Lato', sans-serif;
            background: linear-gradient(135deg, var(--bg-cream) 0%, var(--bg-light) 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        h1 {
            font-family: 'Playfair Display', serif;
            text-align: center;
            color: var(--primary-brown);
            margin-bottom: 10px;
            font-size: 2.5rem;
            font-weight: 700;
            letter-spacing: 1px;
        }

        .subtitle {
            text-align: center;
            color: var(--text-muted);
            margin-bottom: 30px;
            font-size: 1.1rem;
            font-weight: 300;
        }

        /* Search Bar */
        .search-bar {
            margin-bottom: 30px;
            animation: slideDown 0.5s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .search-bar form {
            display: flex;
            gap: 12px;
            max-width: 600px;
            margin: 0 auto;
        }

        .search-input {
            flex: 1;
            padding: 14px 20px;
            border: 2px solid transparent;
            border-radius: 50px;
            font-size: 15px;
            background: white;
            box-shadow: var(--shadow-soft);
            transition: var(--transition-smooth);
        }

        .search-input:focus {
            outline: none;
            border-color: var(--accent-gold);
            box-shadow: var(--shadow-hover);
        }

        .search-btn {
            padding: 14px 30px;
            background: linear-gradient(135deg, var(--primary-brown) 0%, var(--primary-brown-dark) 100%);
            color: white;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-weight: 600;
            font-size: 15px;
            transition: var(--transition-smooth);
            box-shadow: var(--shadow-soft);
        }

        .search-btn:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-hover);
        }

        /* Success/Error Messages */
        .alert {
            max-width: 600px;
            margin: 0 auto 20px;
            padding: 15px 20px;
            border-radius: 10px;
            text-align: center;
            animation: fadeIn 0.5s ease-out;
        }

        .alert-success {
            background: linear-gradient(135deg, #d4edda 0%, #c3e6cb 100%);
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }

        /* Product Cards */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
        }

        .product-card {
            background: white;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: var(--shadow-soft);
            transition: var(--transition-smooth);
            animation: fadeInUp 0.6s ease-out backwards;
        }

        .product-card:nth-child(1) { animation-delay: 0.1s; }
        .product-card:nth-child(2) { animation-delay: 0.2s; }
        .product-card:nth-child(3) { animation-delay: 0.3s; }
        .product-card:nth-child(4) { animation-delay: 0.4s; }
        .product-card:nth-child(5) { animation-delay: 0.5s; }
        .product-card:nth-child(6) { animation-delay: 0.6s; }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-hover);
        }

        .product-image {
            position: relative;
            overflow: hidden;
        }

        .product-image img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            transition: var(--transition-smooth);
        }

        .product-card:hover .product-image img {
            transform: scale(1.08);
        }

        .stock-badge {
            position: absolute;
            top: 12px;
            right: 12px;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        .in-stock {
            background: rgba(40, 167, 69, 0.9);
            color: white;
        }

        .low-stock {
            background: rgba(255, 193, 7, 0.9);
            color: #333;
        }

        .out-of-stock {
            background: rgba(220, 53, 69, 0.9);
            color: white;
        }

        .product-info {
            padding: 20px;
        }

        .product-name {
            font-family: 'Playfair Display', serif;
            font-weight: 600;
            color: var(--primary-brown);
            font-size: 1.25rem;
            margin-bottom: 8px;
        }

        .product-price {
            color: var(--accent-gold-dark);
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .product-description {
            font-size: 14px;
            color: var(--text-muted);
            margin-bottom: 15px;
            line-height: 1.5;
        }

        .add-to-cart-form {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .quantity-input {
            width: 60px;
            padding: 10px;
            border: 2px solid #eee;
            border-radius: 8px;
            text-align: center;
            font-size: 14px;
            transition: var(--transition-smooth);
        }

        .quantity-input:focus {
            outline: none;
            border-color: var(--accent-gold);
        }

        .add-to-cart-btn {
            flex: 1;
            padding: 12px 20px;
            background: linear-gradient(135deg, var(--accent-gold) 0%, var(--accent-gold-dark) 100%);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            transition: var(--transition-smooth);
            position: relative;
            overflow: hidden;
        }

        .add-to-cart-btn:hover:not(:disabled) {
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(212, 165, 116, 0.4);
        }

        .add-to-cart-btn:disabled {
            background: #ccc;
            cursor: not-allowed;
        }

        .add-to-cart-btn.adding {
            pointer-events: none;
        }

        .add-to-cart-btn .btn-text {
            transition: var(--transition-smooth);
        }

        .add-to-cart-btn.adding .btn-text {
            opacity: 0;
        }

        .add-to-cart-btn .spinner {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 20px;
            height: 20px;
            border: 2px solid transparent;
            border-top-color: white;
            border-radius: 50%;
            opacity: 0;
            animation: none;
        }

        .add-to-cart-btn.adding .spinner {
            opacity: 1;
            animation: spin 0.8s linear infinite;
        }

        @keyframes spin {
            to { transform: translate(-50%, -50%) rotate(360deg); }
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-muted);
        }

        .empty-state h3 {
            font-family: 'Playfair Display', serif;
            color: var(--primary-brown);
            margin-bottom: 10px;
        }

        /* Toast Notification */
        .toast-container {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1000;
        }

        .toast {
            background: linear-gradient(135deg, var(--primary-brown) 0%, var(--primary-brown-dark) 100%);
            color: white;
            padding: 15px 25px;
            border-radius: 10px;
            margin-bottom: 10px;
            box-shadow: var(--shadow-hover);
            transform: translateX(120%);
            transition: var(--transition-smooth);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .toast.show {
            transform: translateX(0);
        }

        .toast-icon {
            font-size: 20px;
        }

        /* Responsive */
        @media (max-width: 768px) {
            h1 { font-size: 2rem; }
            .search-bar form {
                flex-direction: column;
            }
            .search-btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>

<!-- Navigation -->
<jsp:include page="navbar.jsp" />

<div class="container">
    <h1>CHOCOLUXE</h1>
    <p class="subtitle">Premium Artisan Chocolates</p>

    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>

    <!-- Search Bar -->
    <div class="search-bar">
        <form method="get" action="${pageContext.request.contextPath}/productCatalogue">
            <input type="text" 
                   name="search" 
                   class="search-input"
                   placeholder="Search our premium chocolates..."
                   value="${param.search}">
            <button type="submit" class="search-btn">Search</button>
        </form>
    </div>

    <!-- Product Grid -->
    <c:choose>
        <c:when test="${not empty products}">
            <div class="products-grid">
                <c:forEach var="product" items="${products}" varStatus="status">
                    <div class="product-card" data-product-id="${product.id}">
                        <div class="product-image">
                            <img src="${pageContext.request.contextPath}${product.imagePath}" 
                                 alt="${product.name}"
                                 onerror="this.src='${pageContext.request.contextPath}/resources/images/productCatalogue/darkChoco.jpg'">
                            <c:choose>
                                <c:when test="${product.stockQty == 0}">
                                    <span class="stock-badge out-of-stock">Out of Stock</span>
                                </c:when>
                                <c:when test="${product.stockQty <= 10}">
                                    <span class="stock-badge low-stock">Only ${product.stockQty} left</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="stock-badge in-stock">In Stock</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="product-info">
                            <div class="product-name">${product.name}</div>
                            <div class="product-price">
                                $<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/>
                            </div>
                            <div class="product-description">${product.description}</div>
                            
                            <form class="add-to-cart-form" onsubmit="return addToCart(event, ${product.id})">
                                <input type="number" 
                                       name="quantity" 
                                       value="1" 
                                       min="1" 
                                       max="${product.stockQty}"
                                       class="quantity-input"
                                       ${product.stockQty == 0 ? 'disabled' : ''}>
                                <button type="submit" 
                                        class="add-to-cart-btn"
                                        ${product.stockQty == 0 ? 'disabled' : ''}>
                                    <span class="btn-text">${product.stockQty == 0 ? 'Out of Stock' : 'Add to Cart'}</span>
                                    <span class="spinner"></span>
                                </button>
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <h3>No Products Found</h3>
                <p>Try adjusting your search or check back later for new arrivals.</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Toast Container -->
<div class="toast-container" id="toastContainer"></div>

<script>
    // Add to Cart with AJAX
    function addToCart(event, productId) {
        event.preventDefault();
        
        const form = event.target;
        const btn = form.querySelector('.add-to-cart-btn');
        const quantity = form.querySelector('.quantity-input').value;
        
        // Add loading state
        btn.classList.add('adding');
        
        // Create form data
        const formData = new FormData();
        formData.append('productId', productId);
        formData.append('quantity', quantity);
        
        // Send AJAX request
        fetch('${pageContext.request.contextPath}/cart/addAjax', {
            method: 'POST',
            body: formData
        })
        .then(response => response.json())
        .then(data => {
            btn.classList.remove('adding');
            
            if (data.success) {
                showToast('✓ Added to cart!', 'success');
                updateCartCount(data.cartCount);
            } else {
                showToast('⚠ ' + (data.message || 'Error adding to cart'), 'error');
            }
        })
        .catch(error => {
            btn.classList.remove('adding');
            // Fallback to regular form submission
            const fallbackForm = document.createElement('form');
            fallbackForm.method = 'POST';
            fallbackForm.action = '${pageContext.request.contextPath}/cart/add';
            
            const productInput = document.createElement('input');
            productInput.type = 'hidden';
            productInput.name = 'productId';
            productInput.value = productId;
            
            const qtyInput = document.createElement('input');
            qtyInput.type = 'hidden';
            qtyInput.name = 'quantity';
            qtyInput.value = quantity;
            
            fallbackForm.appendChild(productInput);
            fallbackForm.appendChild(qtyInput);
            document.body.appendChild(fallbackForm);
            fallbackForm.submit();
        });
        
        return false;
    }
    
    // Show toast notification
    function showToast(message, type) {
        const container = document.getElementById('toastContainer');
        const toast = document.createElement('div');
        toast.className = 'toast';
        toast.innerHTML = '<span class="toast-icon">' + (type === 'success' ? '🍫' : '⚠️') + '</span>' + message;
        
        container.appendChild(toast);
        
        // Trigger animation
        setTimeout(() => toast.classList.add('show'), 10);
        
        // Remove after delay
        setTimeout(() => {
            toast.classList.remove('show');
            setTimeout(() => toast.remove(), 300);
        }, 3000);
    }
    
    // Update cart count in navbar
    function updateCartCount(count) {
        const cartBadge = document.getElementById('cartBadge');
        if (cartBadge) {
            cartBadge.textContent = count;
            cartBadge.style.display = count > 0 ? 'inline-flex' : 'none';
            
            // Add bounce animation
            cartBadge.style.animation = 'none';
            setTimeout(() => {
                cartBadge.style.animation = 'bounce 0.5s ease';
            }, 10);
        }
    }
</script>

</body>
</html>
