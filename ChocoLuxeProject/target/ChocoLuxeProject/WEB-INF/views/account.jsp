<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>My Account - CHOCOLUXE</title>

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
            max-width: 900px;
            margin: 0 auto;
        }

        h1 {
            color: #6b4423;
            text-align: center;
            margin-bottom: 30px;
        }

        .account-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
            gap: 20px;
        }

        .account-section {
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
        }

        .section-title {
            color: #6b4423;
            font-size: 18px;
            font-weight: bold;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 0;
            border-bottom: 1px solid #f5f5f5;
        }

        .info-label {
            color: #666;
            font-weight: 500;
        }

        .info-value {
            color: #333;
            font-weight: 600;
        }

        .stat-card {
            background: #faf6f3;
            padding: 15px;
            border-radius: 6px;
            text-align: center;
            margin-bottom: 15px;
        }

        .stat-number {
            font-size: 32px;
            font-weight: bold;
            color: #6b4423;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #666;
            font-size: 14px;
        }

        .address-box {
            background: #faf6f3;
            padding: 15px;
            border-radius: 6px;
            line-height: 1.6;
            color: #666;
        }

        .edit-btn {
            width: 100%;
            padding: 10px;
            margin-top: 15px;
            background-color: #d4a574;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-weight: bold;
        }

        .edit-btn:hover {
            background-color: #b97c3c;
        }

        .loyalty-badge {
            text-align: center;
            padding: 20px;
            background: linear-gradient(135deg, #d4a574, #8b5a2b);
            color: white;
            border-radius: 8px;
            margin-bottom: 15px;
        }

        .badge-title {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .badge-subtitle {
            font-size: 14px;
            opacity: 0.9;
        }

        .points-bar {
            width: 100%;
            height: 20px;
            background-color: #eee;
            border-radius: 10px;
            overflow: hidden;
            margin: 15px 0;
        }

        .points-fill {
            height: 100%;
            background: linear-gradient(to right, #d4a574, #8b5a2b);
            width: 65%;
        }

        .points-text {
            text-align: center;
            color: #666;
            font-size: 13px;
            margin-top: 5px;
        }

        @media (max-width: 768px) {
            .account-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>

<body>
    <!-- Include Navbar -->
    <jsp:include page="navbar.jsp" />

    <div class="container">
        <h1>My Account</h1>

        <div class="account-grid">
            <!-- Personal Information Section -->
            <div class="account-section">
                <div class="section-title">Personal Information</div>
                
                <div class="info-row">
                    <span class="info-label">Full Name:</span>
                    <span class="info-value">M.Usman</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Email:</span>
                    <span class="info-value">musman@email.com</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Phone:</span>
                    <span class="info-value">+6011 2578 4516</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Member Since:</span>
                    <span class="info-value">January 2024</span>
                </div>

                <button class="edit-btn">Edit Profile</button>
            </div>

            <!-- Order Statistics Section -->
            <div class="account-section">
                <div class="section-title">Order Statistics</div>
                
                <div class="stat-card">
                    <div class="stat-number">15</div>
                    <div class="stat-label">Total Orders</div>
                </div>

                <div class="stat-card">
                    <div class="stat-number">$347.85</div>
                    <div class="stat-label">Total Spent</div>
                </div>

                <div class="stat-card">
                    <div class="stat-number">3</div>
                    <div class="stat-label">Active Orders</div>
                </div>
            </div>

            <!-- Shipping Address Section -->
            <div class="account-section">
                <div class="section-title">Default Shipping Address</div>
                
                <div class="address-box">
                    <strong>M.Usman</strong><br>
                    123 Chocolate Lane<br>
                    Sweet City, SC 12345<br>
                    Malaysia
                </div>

                <button class="edit-btn">Edit Address</button>
            </div>

            <!-- Loyalty Program Section -->
            <div class="account-section">
                <div class="section-title">Loyalty Program</div>
                
                <div class="loyalty-badge">
                    <div class="badge-title">🍫 Gold Member</div>
                    <div class="badge-subtitle">Premium Chocolate Lover</div>
                </div>

                <div class="points-bar">
                    <div class="points-fill"></div>
                </div>
                <div class="points-text">650 / 1000 points to Platinum</div>

                <div class="info-row">
                    <span class="info-label">Current Points:</span>
                    <span class="info-value">650 pts</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Rewards Available:</span>
                    <span class="info-value">2 rewards</span>
                </div>

                <button class="edit-btn">View Rewards</button>
            </div>

            <!-- Payment Methods Section -->
            <div class="account-section">
                <div class="section-title">Payment Methods</div>
                
                <div class="info-row">
                    <span class="info-label">Visa</span>
                    <span class="info-value">•••• 4532</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Mastercard</span>
                    <span class="info-value">•••• 8901</span>
                </div>

                <div class="info-row">
                    <span class="info-label">PayPal</span>
                    <span class="info-value">Connected</span>
                </div>

                <button class="edit-btn">Manage Payment Methods</button>
            </div>

            <!-- Preferences Section -->
            <div class="account-section">
                <div class="section-title">Preferences</div>
                
                <div class="info-row">
                    <span class="info-label">Newsletter:</span>
                    <span class="info-value">Subscribed ✓</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Order Updates:</span>
                    <span class="info-value">Email & SMS</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Favorite Chocolate:</span>
                    <span class="info-value">Dark Chocolate</span>
                </div>

                <div class="info-row">
                    <span class="info-label">Language:</span>
                    <span class="info-value">English</span>
                </div>

                <button class="edit-btn">Update Preferences</button>
            </div>
        </div>
    </div>

</body>
</html>