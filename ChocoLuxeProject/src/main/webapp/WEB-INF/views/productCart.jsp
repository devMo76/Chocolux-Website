<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ taglib prefix="fmt"
uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>Shopping Cart - CHOCOLUXE</title>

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
				max-width: 800px;
				margin: 0 auto;
				background: white;
				padding: 20px;
				border-radius: 8px;
				box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
			}

			h1 {
				color: #6b4423;
				margin-bottom: 20px;
			}

			.cart-empty {
				text-align: center;
				color: #666;
				padding: 40px;
			}

			.cart-items {
				display: none;
			}
			.cart-items.active {
				display: block;
			}

			.cart-item {
				display: flex;
				justify-content: space-between;
				align-items: center;
				padding: 15px;
				border-bottom: 1px solid #eee;
			}

			.item-info {
				flex: 1;
			}
			.item-name {
				font-weight: bold;
				color: #6b4423;
			}
			.item-price {
				color: #d4a574;
				margin-top: 5px;
			}

			.item-quantity {
				display: flex;
				align-items: center;
				gap: 5px;
			}

			.quantity-btn {
				width: 25px;
				height: 25px;
				background-color: #d4a574;
				color: white;
				border: none;
				border-radius: 3px;
				cursor: pointer;
			}

			.quantity-btn:hover {
				background-color: #8b5a2b;
			}

			.remove-btn {
				background-color: #dc3545;
				color: white;
				padding: 5px 10px;
				border: none;
				border-radius: 3px;
				cursor: pointer;
				width: auto;
				white-space: nowrap;
				margin-left: 10px;
			}

			.cart-summary {
				margin-top: 20px;
				padding-top: 20px;
				border-top: 2px solid #eee;
			}

			.summary-row {
				display: flex;
				justify-content: space-between;
				margin: 10px 0;
			}
			.total {
				font-weight: bold;
				color: #6b4423;
				font-size: 18px;
			}

			button {
				width: 100%;
				padding: 12px;
				margin-top: 15px;
				background-color: #6b4423;
				color: white;
				border: none;
				border-radius: 4px;
				cursor: pointer;
				font-size: 16px;
			}

			button:hover {
				background-color: #4a2f17;
			}

			.add-item-btn {
				background-color: #d4a574;
				margin-bottom: 20px;
			}

			form {
				display: inline;
				margin: 0;
			}
		</style>
	</head>

	<body>
		<!-- INCLUDE NAVBAR -->
		<jsp:include page="navbar.jsp" />

		<div class="container">
			<h1>CHOCOLUXE - Shopping Cart</h1>

			<c:if test="${empty cartItems}">
				<div id="emptyMessage" class="cart-empty">Your cart is empty</div>
			</c:if>

			<c:if test="${not empty cartItems}">
				<div id="cartItems" class="cart-items active">
					<div id="itemsContainer">
						<c:forEach items="${cartItems}" var="item">
							<div class="cart-item">
								<div class="item-info">
									<div class="item-name">${item.product.name}</div>
									<div class="item-price">
										$<fmt:formatNumber
											value="${item.product.price}"
											type="currency"
											currencySymbol=""
											maxFractionDigits="2"
										/>
										each
									</div>
								</div>
								<div class="item-quantity">
									<form
										method="post"
										action="${pageContext.request.contextPath}/cart/update"
										style="display: inline"
									>
										<input
											type="hidden"
											name="productId"
											value="${item.product.id}"
										/>
										<input
											type="hidden"
											name="quantity"
											value="${item.quantity - 1}"
										/>
										<button type="submit" class="quantity-btn">−</button>
									</form>
									<span>${item.quantity}</span>
									<form
										method="post"
										action="${pageContext.request.contextPath}/cart/update"
										style="display: inline"
									>
										<input
											type="hidden"
											name="productId"
											value="${item.product.id}"
										/>
										<input
											type="hidden"
											name="quantity"
											value="${item.quantity + 1}"
										/>
										<button type="submit" class="quantity-btn">+</button>
									</form>
								</div>
								<span>
									$<fmt:formatNumber
										value="${item.lineTotal}"
										type="currency"
										currencySymbol=""
										maxFractionDigits="2"
									/>
								</span>
								<form
									method="post"
									action="${pageContext.request.contextPath}/cart/remove"
									style="display: inline"
								>
									<input
										type="hidden"
										name="productId"
										value="${item.product.id}"
									/>
									<button type="submit" class="remove-btn">Remove</button>
								</form>
							</div>
						</c:forEach>
					</div>

					<div class="cart-summary">
						<div class="summary-row">
							<span>Subtotal:</span>
							<span id="subtotal">
								$<fmt:formatNumber
									value="${cartTotal}"
									type="currency"
									currencySymbol=""
									maxFractionDigits="2"
								/>
							</span>
						</div>

						<div class="summary-row">
							<span>Tax (10%):</span>
							<fmt:formatNumber
								var="taxAmount"
								value="${cartTotal * 0.1}"
								type="number"
								maxFractionDigits="2"
							/>
							<span id="tax">$${taxAmount}</span>
						</div>

						<div class="summary-row total">
							<span>Total:</span>
							<fmt:formatNumber
								var="grandTotal"
								value="${cartTotal * 1.1}"
								type="number"
								maxFractionDigits="2"
							/>
							<span id="total">$${grandTotal}</span>
						</div>

						<form method="get" action="/ChocoLuxeProject/checkout">
							<button type="submit">Proceed to Checkout</button>
						</form>
					</div>
				</div>
			</c:if>
		</div>

		<script>
			// No longer using JavaScript-based cart; using server-side data
		</script>
	</body>
</html>
