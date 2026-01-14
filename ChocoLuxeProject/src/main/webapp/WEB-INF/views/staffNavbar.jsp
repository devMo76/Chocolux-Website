<style>
  /* ===== Navbar Styling ===== */
  .navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background-color: #6b4423;
    padding: 12px 40px;
    border-radius: 8px;
    box-shadow: 0 2px 10px rgba(0, 0, 0, 0.15);
    margin-bottom: 25px;
  }

  .nav-logo {
    font-size: 20px;
    font-weight: bold;
    color: #fff;
    letter-spacing: 1px;
    text-decoration: none;
  }

  .nav-links {
    list-style: none;
    display: flex;
    gap: 25px;
    margin: 0;
    padding: 0;
  }

  .nav-links li a {
    text-decoration: none;
    color: #f5f5f5;
    font-weight: 500;
    transition: color 0.3s, border-bottom 0.3s;
    padding-bottom: 3px;
  }

  .nav-links li a:hover {
    color: #d4a574;
    border-bottom: 2px solid #d4a574;
  }

  .nav-btn {
    background-color: #d4a574;
    color: #6b4423;
    border: none;
    padding: 8px 16px;
    font-weight: bold;
    border-radius: 5px;
    cursor: pointer;
    transition: all 0.3s ease;
  }

  .nav-btn:hover {
    background-color: #b97c3c;
    color: #fff;
  }
</style>

<nav class="navbar">
  <a href="#" class="nav-logo">CHOCOLUXE</a>
  
  <ul class="nav-links">
    <li><a href="dashboard">Dashboard</a></li>
    <li><a href="orderManagement">Orders</a></li>
    <li><a href="reports">Reports</a></li>
  </ul>


</nav>
