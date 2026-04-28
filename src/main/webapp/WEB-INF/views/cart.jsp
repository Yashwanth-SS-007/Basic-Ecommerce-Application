<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>My Cart</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #667eea, #764ba2);
            min-height: 100vh;
        }

        .cart-container {
            margin-top: 50px;
        }

        .card {
            border-radius: 15px;
            transition: 0.3s;
        }

        .card:hover {
            transform: scale(1.02);
            box-shadow: 0px 10px 25px rgba(0,0,0,0.2);
        }

        .btn-custom {
            background: #ff6a00;
            color: white;
            border-radius: 25px;
        }

        .btn-custom:hover {
            background: #ee5a00;
        }

        .total-box {
            background: white;
            padding: 20px;
            border-radius: 15px;
        }
    </style>
</head>

<body>

<div class="container cart-container">

    <h2 class="text-center text-white mb-4">Your Cart</h2>

    <div class="row">

        <!-- CART ITEMS -->
        <div class="col-md-8">

            <c:forEach var="item" items="${cartItems}">
                <div class="card mb-3 p-3">
                    <div class="row align-items-center">

                        <div class="col-md-3">
                            <img src="https://via.placeholder.com/150" class="img-fluid rounded">
                        </div>

                        <div class="col-md-5">
                            <h5>${item.product.productname}</h5>
                            <p class="text-muted">${item.product.description}</p>
                        </div>

                        <div class="col-md-2">
                            <h6>₹ ${item.product.price}</h6>
                        </div>

                        <div class="col-md-2 text-center">
                            <p>Qty: ${item.quantity}</p>
                            <a href="/removeFromCart/${item.id}" class="btn btn-danger btn-sm">Remove</a>
                        </div>

                    </div>
                </div>
            </c:forEach>

        </div>

        <!-- TOTAL SECTION -->
        <div class="col-md-4">

            <div class="total-box">

                <h4>Order Summary</h4>
                <hr>

                <p>Total Items: <strong>${fn:length(cartItems)}</strong></p>

                <p>
                    Total Price: 
                    <strong>₹ ${totalAmount}</strong>
                </p>

                <hr>

                <button class="btn btn-custom w-100 mb-2">
                    Proceed to Checkout
                </button>

                <a href="/" class="btn btn-secondary w-100">
                    Continue Shopping
                </a>

            </div>

        </div>

    </div>

</div>

</body>
</html>