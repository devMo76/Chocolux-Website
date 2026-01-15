<%@ page contentType="text/html;charset=UTF-8" language="java" %> <%@ taglib
prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> <%@ taglib prefix="fmt"
uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>Review & Feedback - CHOCOLUXE</title>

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
			}

			h1 {
				color: #6b4423;
				margin-bottom: 20px;
			}

			.review-form {
				background: white;
				padding: 20px;
				border-radius: 8px;
				box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
				margin-bottom: 30px;
			}

			h2 {
				color: #6b4423;
				margin-bottom: 15px;
				font-size: 18px;
			}

			select,
			textarea {
				width: 100%;
				padding: 10px;
				margin: 10px 0;
				border: 1px solid #ddd;
				border-radius: 4px;
				font-family: Arial, sans-serif;
			}

			.rating-section {
				margin: 15px 0;
			}

			.stars {
				display: flex;
				gap: 5px;
			}

			.star {
				font-size: 30px;
				cursor: pointer;
				color: #ddd;
			}

			.star.active {
				color: #ffc107;
			}

			button {
				width: 100%;
				padding: 12px;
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

			.reviews-section {
				margin-top: 30px;
			}

			.review-card {
				background: white;
				padding: 20px;
				border-radius: 8px;
				box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
				margin-bottom: 15px;
			}

			.review-header {
				display: flex;
				justify-content: space-between;
				align-items: start;
				margin-bottom: 10px;
			}

			.reviewer-name {
				font-weight: bold;
				color: #6b4423;
			}

			.review-rating {
				color: #ffc107;
				font-size: 14px;
			}

			.review-date {
				font-size: 13px;
				color: #999;
			}

			.review-text {
				color: #333;
				line-height: 1.6;
				margin-top: 10px;
			}

			.success-message {
				background-color: #d4edda;
				color: #155724;
				padding: 15px;
				border-radius: 4px;
				margin-bottom: 15px;
				display: none;
			}
		</style>
	</head>

	<body>
		<!-- Include Navbar -->
		<jsp:include page="navbar.jsp" />

		<div class="container">
			<h1>CHOCOLUXE - Review & Feedback</h1>

			<div class="review-form">
				<h2>Write a Review</h2>

				<c:if test="${not empty successMessage}">
					<div class="success-message" style="display: block">
						${successMessage}
					</div>
				</c:if>

				<c:if test="${not empty error}">
					<div
						style="
							background-color: #f8d7da;
							color: #721c24;
							padding: 15px;
							border-radius: 4px;
							margin-bottom: 15px;
						"
					>
						${error}
					</div>
				</c:if>

				<form
					id="reviewForm"
					method="POST"
					action="${pageContext.request.contextPath}/addReview"
					onsubmit="return validateReviewForm()"
				>
					<select name="productId" required>
						<option value="">Select a product...</option>
						<c:forEach items="${products}" var="product">
							<option value="${product.id}">${product.name}</option>
						</c:forEach>
					</select>

					<div class="rating-section">
						<label>Rating:</label>
						<div class="stars" id="ratingStars">
							<span class="star" onclick="setRating(1)">★</span>
							<span class="star" onclick="setRating(2)">★</span>
							<span class="star" onclick="setRating(3)">★</span>
							<span class="star" onclick="setRating(4)">★</span>
							<span class="star" onclick="setRating(5)">★</span>
						</div>
						<span id="ratingValue">0/5</span>
						<input
							type="hidden"
							id="ratingInput"
							name="rating"
							value="0"
							required
							min="1"
							max="5"
						/>
					</div>

					<textarea
						name="comment"
						placeholder="Share your thoughts about this product..."
						rows="5"
						required
					></textarea>

					<button type="submit">Submit Review</button>
				</form>
			</div>

			<div class="reviews-section">
				<h2>Customer Reviews</h2>
				<c:if test="${empty myReviews}">
					<div
						style="
							background-color: #f9f9f9;
							padding: 20px;
							border-radius: 8px;
							text-align: center;
							color: #999;
						"
					>
						No reviews yet. Be the first to share your feedback!
					</div>
				</c:if>
				<c:forEach items="${myReviews}" var="review">
					<div class="review-card">
						<div class="review-header">
							<div>
								<div class="reviewer-name">
									<c:if test="${not empty review.customerName}"
										>${review.customerName}</c:if
									>
									<c:if test="${empty review.customerName}">Anonymous</c:if>
								</div>
								<div class="review-date">
									<c:if test="${not empty review.productName}"
										>${review.productName} -
									</c:if>
									<c:if test="${not empty review.createdAt}">
										${review.createdAt.toLocalDate()}
									</c:if>
								</div>
							</div>
							<div class="review-rating">
								<c:forEach begin="1" end="${review.rating}">★</c:forEach
								><c:forEach begin="1" end="${5 - review.rating}">☆</c:forEach>
							</div>
						</div>
						<div class="review-text">
							<c:if test="${not empty review.comment}">${review.comment}</c:if>
							<c:if test="${empty review.comment}"
								><em>No comment provided</em></c:if
							>
						</div>
					</div>
				</c:forEach>
			</div>
		</div>

		<script>
			var currentRating = 0;
			function setRating(rating) {
				currentRating = rating;
				document.getElementById("ratingInput").value = rating;
				var stars = document.querySelectorAll(".star");
				for (var i = 0; i < stars.length; i++) {
					if (i < rating) {
						stars[i].classList.add("active");
					} else {
						stars[i].classList.remove("active");
					}
				}
				document.getElementById("ratingValue").textContent = rating + "/5";
			}

			function validateReviewForm() {
				var rating = parseInt(document.getElementById("ratingInput").value);
				if (rating < 1 || rating > 5) {
					alert("Please select a rating between 1 and 5 stars");
					return false;
				}
				return true;
			}
		</script>
	</body>
</html>
