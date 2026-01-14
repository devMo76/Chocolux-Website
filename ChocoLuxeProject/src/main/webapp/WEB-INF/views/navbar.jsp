<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<style>
.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background-color: #6b4423;
    padding: 12px 40px;
    border-radius: 8px;
    margin-bottom: 25px;
}
.nav-logo {
    font-size: 20px;
    font-weight: bold;
    color: #fff;
    text-decoration: none;
}
.nav-links {
    list-style: none;
    display: flex;
    gap: 25px;
}
.nav-links li a {
    text-decoration: none;
    color: #fff;
    padding-bottom: 3px;
}
.nav-links li a:hover,
.nav-links li a.active {
    color: #d4a574;
    border-bottom: 2px solid #d4a574;
}
.nav-btn {
    background-color: #d4a574;
    color: #6b4423;
    padding: 8px 16px;
    border-radius: 5px;
    text-decoration: none;
}
.nav-btn:hover {
    background-color: #b97c3c;
    color: #fff;
}
</style>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/shop" class="nav-logo">CHOCOLUXE</a>

    <ul class="nav-links">
        <li><a href="${pageContext.request.contextPath}/productCatalogue">Shop</a></li>
        <li><a href="trackOrder">Track Order</a></li>
        <li><a href="addReview">Add Review</a></li>
        <li><a href="account">Account</a></li>
        <li><a href="${pageContext.request.contextPath}/logout">Logout</a></li>
    </ul>

    <a href="${pageContext.request.contextPath}/productCart" class="nav-btn">Cart</a>
</nav>
