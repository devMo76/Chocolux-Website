<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Shopping Cart - CHOCOLUXE</title>

    <style>
      * { margin: 0; padding: 0; box-sizing: border-box; }
      body { font-family: Arial, sans-serif; background-color: #f5f5f5; padding: 20px; }

      .container {
        max-width: 800px;
        margin: 0 auto;
        background: white;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      }

      h1 { color: #6b4423; margin-bottom: 20px; }

      .cart-empty { text-align: center; color: #666; padding: 40px; }

      .cart-items { display: none; }
      .cart-items.active { display: block; }

      .cart-item {
        display: flex; justify-content: space-between; align-items: center;
        padding: 15px; border-bottom: 1px solid #eee;
      }

      .item-info { flex: 1; }
      .item-name { font-weight: bold; color: #6b4423; }
      .item-price { color: #d4a574; margin-top: 5px; }

      .item-quantity {
        display: flex;
        align-items: center;
        gap: 5px;
      }

      .quantity-btn {
        width: 25px; height: 25px;
        background-color: #d4a574; color: white;
        border: none; border-radius: 3px; cursor: pointer;
      }

      .quantity-btn:hover { background-color: #8b5a2b; }

      .remove-btn {
        background-color: #dc3545; color: white;
        padding: 5px 10px; border: none; border-radius: 3px;
        cursor: pointer; width: auto; white-space: nowrap;
        margin-left: 10px;
      }

      .cart-summary {
        margin-top: 20px; padding-top: 20px; border-top: 2px solid #eee;
      }

      .summary-row { display: flex; justify-content: space-between; margin: 10px 0; }
      .total { font-weight: bold; color: #6b4423; font-size: 18px; }

      button {
        width: 100%; padding: 12px; margin-top: 15px;
        background-color: #6b4423; color: white;
        border: none; border-radius: 4px;
        cursor: pointer; font-size: 16px;
      }

      button:hover { background-color: #4a2f17; }

      .add-item-btn {
        background-color: #d4a574; margin-bottom: 20px;
      }
    </style>
  </head>

  <body>

    <!-- INCLUDE NAVBAR -->
    <jsp:include page="navbar.jsp" />

    <div class="container">
      <h1>CHOCOLUXE - Shopping Cart</h1>

      <button class="add-item-btn" onclick="addRandomItem()">
        Add Sample Item
      </button>

      <div id="emptyMessage" class="cart-empty">Your cart is empty</div>

      <div id="cartItems" class="cart-items">
        <div id="itemsContainer"></div>

        <div class="cart-summary">
          <div class="summary-row">
            <span>Subtotal:</span>
            <span id="subtotal">$0.00</span>
          </div>

          <div class="summary-row">
            <span>Tax (10%):</span>
            <span id="tax">$0.00</span>
          </div>

          <div class="summary-row total">
            <span>Total:</span>
            <span id="total">$0.00</span>
          </div>

          <button onclick="checkout()">Proceed to Checkout</button>
        </div>
      </div>
    </div>

    <script>
      var productsList = [
        { id: 1, name: "Dark Chocolate",  price: 5.99 },
        { id: 2, name: "Milk Chocolate",  price: 4.99 },
        { id: 3, name: "Hazelnut Delight", price: 6.99 },
      ];

      var cart = [];

      function addRandomItem() {
        var product = productsList[Math.floor(Math.random() * productsList.length)];
        var existing = null;
        
        for (var i = 0; i < cart.length; i++) {
          if (cart[i].id === product.id) {
            existing = cart[i];
            break;
          }
        }

        if (existing) {
          existing.quantity++;
        } else {
          cart.push({ 
            id: product.id, 
            name: product.name, 
            price: product.price, 
            quantity: 1 
          });
        }

        updateCart();
      }

      function updateQuantity(id, change) {
        var item = null;
        for (var i = 0; i < cart.length; i++) {
          if (cart[i].id === id) {
            item = cart[i];
            break;
          }
        }
        
        if (!item) return;

        item.quantity += change;

        if (item.quantity <= 0) {
          removeItem(id);
        } else {
          updateCart();
        }
      }

      function removeItem(id) {
        var newCart = [];
        for (var i = 0; i < cart.length; i++) {
          if (cart[i].id !== id) {
            newCart.push(cart[i]);
          }
        }
        cart = newCart;
        updateCart();
      }

      function updateCart() {
        var container = document.getElementById("itemsContainer");
        if (!container) {
          console.error("itemsContainer not found");
          return;
        }
        
        container.innerHTML = "";

        if (cart.length === 0) {
          document.getElementById("emptyMessage").style.display = "block";
          document.getElementById("cartItems").classList.remove("active");
          return;
        }

        document.getElementById("emptyMessage").style.display = "none";
        document.getElementById("cartItems").classList.add("active");

        for (var i = 0; i < cart.length; i++) {
          var item = cart[i];
          var itemTotal = (item.price * item.quantity).toFixed(2);
          
          var html = 
            '<div class="cart-item">' +
              '<div class="item-info">' +
                '<div class="item-name">' + item.name + '</div>' +
                '<div class="item-price">$' + item.price.toFixed(2) + ' each</div>' +
              '</div>' +
              '<div class="item-quantity">' +
                '<button class="quantity-btn" onclick="updateQuantity(' + item.id + ', -1)">-</button>' +
                '<span>' + item.quantity + '</span>' +
                '<button class="quantity-btn" onclick="updateQuantity(' + item.id + ', 1)">+</button>' +
              '</div>' +
              '<span>$' + itemTotal + '</span>' +
              '<button class="remove-btn" onclick="removeItem(' + item.id + ')">Remove</button>' +
            '</div>';
          
          container.innerHTML += html;
        }

        var subtotal = 0;
        for (var i = 0; i < cart.length; i++) {
          subtotal += cart[i].price * cart[i].quantity;
        }
        
        var tax = subtotal * 0.1;
        var total = subtotal + tax;

        document.getElementById("subtotal").textContent = "$" + subtotal.toFixed(2);
        document.getElementById("tax").textContent = "$" + tax.toFixed(2);
        document.getElementById("total").textContent = "$" + total.toFixed(2);
      }

      function checkout() {
    	    alert("Proceeding to checkout with " + cart.length + " items");
    	    window.location.href = "checkout";
    	}


      updateCart();
    </script>

  </body>
</html>