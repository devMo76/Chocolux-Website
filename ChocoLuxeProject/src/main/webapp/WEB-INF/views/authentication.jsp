<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
	<head>
		<meta charset="UTF-8" />
		<meta name="viewport" content="width=device-width, initial-scale=1.0" />
		<title>Authentication & Authorization - CHOCOLUXE</title>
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
				max-width: 600px;
				margin: 0 auto;
				background: white;
				padding: 30px;
				border-radius: 8px;
				box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
			}
			h1 {
				text-align: center;
				color: #6b4423;
				margin-bottom: 30px;
			}
			.tab-buttons {
				display: flex;
				gap: 10px;
				margin-bottom: 20px;
			}
			button {
				flex: 1;
				padding: 10px;
				background-color: #d4a574;
				border: none;
				color: white;
				cursor: pointer;
				border-radius: 4px;
				font-size: 14px;
			}
			button.active {
				background-color: #6b4423;
			}
			.form-section {
				display: none;
			}
			.form-section.active {
				display: block;
			}
			input {
				width: 100%;
				padding: 10px;
				margin: 10px 0;
				border: 1px solid #ddd;
				border-radius: 4px;
			}
			.submit-btn {
				width: 100%;
				padding: 12px;
				background-color: #6b4423;
				color: white;
				border: none;
				border-radius: 4px;
				cursor: pointer;
				margin-top: 10px;
				font-size: 16px;
			}
			.submit-btn:hover {
				background-color: #4a2f17;
			}
			.message {
				margin-top: 15px;
				padding: 10px;
				background-color: #d4edda;
				color: #155724;
				border-radius: 4px;
				display: none;
			}
			/* Show server-side errors visibly */
			.message.error {
				background-color: #f8d7da;
				color: #721c24;
				display: block;
			}
		</style>
	</head>
	<body>
		<!-- CUSTOMER NAVBAR -->
		<jsp:include page="navbar.jsp" />

		<div class="container">
			<h1>CHOCOLUXE - Authentication</h1>

			<%
				boolean hasError = request.getAttribute("error") != null;
				boolean isRegisterContext = hasError &&
					(request.getParameter("fullName") != null || request.getParameter("confirmPassword") != null);
			%>

			<% if (hasError) { %>
				<div class="message error"><%= request.getAttribute("error") %></div>
			<% } %>

			<div class="tab-buttons">
				<button class="<%= (isRegisterContext || !hasError) ? "active" : "" %>" onclick="showTab(event, 'register')">
					Register
				</button>
				<button class="<%= (!isRegisterContext && hasError) ? "active" : "" %>" onclick="showTab(event, 'login')">Login</button>
			</div>

			<div id="register" class="form-section <%= (isRegisterContext || !hasError) ? "active" : "" %>">
				<h2>Create Account</h2>
`
				<form
					id="registerForm"
					method="post"
					action="/ChocoLuxeProject/register"
					onsubmit="return validateRegister()"
				>
					<input
						type="text"
						id="regName"
						name="fullName"
						placeholder="Full Name"
						required
					/>

					<input type="email" id="regEmail" name="email" placeholder="Email" required />

					<input
						type="password"
						id="regPassword"
						name="password"
						placeholder="Password"
						required
					/>

					<input
						type="password"
						id="regConfirm"
						name="confirmPassword"
						placeholder="Confirm Password"
						required
					/>

					<button type="submit" class="submit-btn">Register</button>
				</form>

				<div id="regMessage" class="message"></div>
			</div>

			<div id="login" class="form-section <%= (!isRegisterContext && hasError) ? "active" : "" %>">
				<h2>Login</h2>
				<form method="post" action="${pageContext.request.contextPath}/login" id="loginForm">
					<input type="email" id="loginEmail" name="email" placeholder="Email" required />
					<input type="password" id="loginPassword" name="password" placeholder="Password" required />
					<button type="submit" class="submit-btn">Login</button>
				</form>
				<div id="loginMessage" class="message"></div>
			</div>
		</div>

		<script>
			function showTab(e, tab) {
				document
					.querySelectorAll(".form-section")
					.forEach((el) => el.classList.remove("active"));
				document.getElementById(tab).classList.add("active");
				document
					.querySelectorAll(".tab-buttons button")
					.forEach((el) => el.classList.remove("active"));
				e.target.classList.add("active");
			}

			function validateRegister() {
				const name = document.getElementById("regName").value.trim();
				const email = document.getElementById("regEmail").value.trim();
				const password = document.getElementById("regPassword").value;
				const confirm = document.getElementById("regConfirm").value;

				if (!name || !email || !password || !confirm) {
					showMessage("regMessage", "Please fill all fields", false);
					return false;
				}

				if (password !== confirm) {
					showMessage("regMessage", "Passwords do not match", false);
					return false;
				}

				return true; // ✅ allow form submission
			}

			// login now posts directly via the form

			function showMessage(elementId, text, success) {
				const msg = document.getElementById(elementId);
				msg.textContent = text;
				msg.style.backgroundColor = success ? "#d4edda" : "#f8d7da";
				msg.style.color = success ? "#155724" : "#721c24";
				msg.style.display = "block";
			}
		</script>
	</body>
</html>
