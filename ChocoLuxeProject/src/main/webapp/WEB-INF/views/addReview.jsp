<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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

            <div id="successMsg" class="success-message">
                Thank you! Your review has been posted.
            </div>

            <select id="productSelect">
                <option>Select a product...</option>
                <option value="Dark Chocolate">Dark Chocolate</option>
                <option value="Milk Chocolate">Milk Chocolate</option>
                <option value="Hazelnut Delight">Hazelnut Delight</option>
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
            </div>

            <textarea id="reviewText" placeholder="Share your thoughts about this product..." rows="5"></textarea>

            <button onclick="submitReview()">Submit Review</button>
        </div>

        <div class="reviews-section">
            <h2>Customer Reviews</h2>
            <div id="reviewsContainer"></div>
        </div>
    </div>

    <script>
        var currentRating = 0;

        var reviews = [
            {
                name: "Sarah Johnson",
                product: "Dark Chocolate",
                rating: 5,
                date: "2024-11-08",
                text: "Absolutely delicious! Rich flavor and high quality. Highly recommend!"
            },
            {
                name: "Mike Brown",
                product: "Milk Chocolate",
                rating: 4,
                date: "2024-11-07",
                text: "Very smooth and creamy. Great value for money."
            },
            {
                name: "Emma Wilson",
                product: "Hazelnut Delight",
                rating: 5,
                date: "2024-11-06",
                text: "The hazelnut filling is perfect. This is my favorite!"
            }
        ];

        function setRating(rating) {
            currentRating = rating;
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

        function submitReview() {
            var product = document.getElementById("productSelect").value;
            var text = document.getElementById("reviewText").value;

            if (product === "Select a product..." || currentRating === 0 || !text) {
                alert("Please fill all fields");
                return;
            }

            var today = new Date();
            var dateStr = today.getFullYear() + "-" + 
                         String(today.getMonth() + 1).padStart(2, '0') + "-" + 
                         String(today.getDate()).padStart(2, '0');

            var newReview = {
                name: "You",
                product: product,
                rating: currentRating,
                date: dateStr,
                text: text
            };
            
            reviews.unshift(newReview);

            document.getElementById("successMsg").style.display = "block";
            document.getElementById("reviewText").value = "";
            document.getElementById("productSelect").value = "Select a product...";
            setRating(0);

            setTimeout(function() {
                document.getElementById("successMsg").style.display = "none";
                displayReviews();
            }, 1000);
        }

        function repeatString(str, count) {
            var result = "";
            for (var i = 0; i < count; i++) {
                result += str;
            }
            return result;
        }

        function displayReviews() {
            var container = document.getElementById("reviewsContainer");
            if (!container) {
                console.error("reviewsContainer not found");
                return;
            }
            container.innerHTML = "";

            for (var i = 0; i < reviews.length; i++) {
                var review = reviews[i];
                var card = document.createElement("div");
                card.className = "review-card";

                var filledStars = repeatString("★", review.rating);
                var emptyStars = repeatString("☆", 5 - review.rating);

                card.innerHTML = 
                    '<div class="review-header">' +
                        '<div>' +
                            '<div class="reviewer-name">' + review.name + '</div>' +
                            '<div class="review-date">' + review.product + ' - ' + review.date + '</div>' +
                        '</div>' +
                        '<div class="review-rating">' +
                            filledStars + emptyStars +
                        '</div>' +
                    '</div>' +
                    '<div class="review-text">' + review.text + '</div>';

                container.appendChild(card);
            }
        }

        displayReviews();
    </script>

</body>
</html>