<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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
    </style>
</head>

<body>

    <!-- include Navbar -->
    <jsp:include page="staffNavbar.jsp" />

    <div class="container">
        <h1>CHOCOLUXE - Staff Login</h1>

        <div id="login" class="form-section active">
            <h2>Login</h2>

            <input type="text" id="staffId" placeholder="Staff ID" />
            <input type="email" id="loginEmail" placeholder="Email" />
            <input type="password" id="loginPassword" placeholder="Password" />

            <button class="submit-btn" onclick="login()">Login</button>

            <div id="loginMessage" class="message"></div>
        </div>
    </div>

    <script>
        function login() {
            const email = document.getElementById("loginEmail").value;
            const password = document.getElementById("loginPassword").value;
            const user = JSON.parse(localStorage.getItem("user") || "{}");

            if (email === user.email && password === user.password) {
                localStorage.setItem("loggedIn", "true");
                showMessage(
                    "loginMessage",
                    "Login successful! Welcome " + user.name,
                    true
                );
            } else {
                showMessage("loginMessage", "Invalid credentials", false);
            }
        }

        function logout() {
            localStorage.removeItem("loggedIn");
            showMessage("loginMessage", "Logged out successfully", true);
        }

        function showMessage(id, text, success) {
            const msg = document.getElementById(id);
            msg.textContent = text;
            msg.style.backgroundColor = success ? "#d4edda" : "#f8d7da";
            msg.style.color = success ? "#155724" : "#721c24";
            msg.style.display = "block";
        }
    </script>

</body>

</html>
