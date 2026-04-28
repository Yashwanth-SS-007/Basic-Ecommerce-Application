<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title>E-Commerce Store</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(to right, #1e3c72, #2a5298);
	color: white;
}

.navbar {
	background: rgba(0, 0, 0, 0.6);
	backdrop-filter: blur(10px);
}

.card {
	border: none;
	border-radius: 20px;
	transition: all 0.3s ease;
	overflow: hidden;
}

.card:hover {
	transform: translateY(-10px) scale(1.03);
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.4);
}

.card img {
	height: 200px;
	object-fit: cover;
}

.btn-custom {
	background: #ff7b00;
	border: none;
	transition: 0.3s;
}

.btn-custom:hover {
	background: #ff5500;
	transform: scale(1.05);
}

h1 {
	font-weight: bold;
	text-shadow: 2px 2px 10px rgba(0, 0, 0, 0.5);
}
</style>
</head>

<body>


	<nav class="navbar navbar-expand-lg navbar-dark">
		<div class="container">
			<a class="navbar-brand fw-bold">MyStore</a>
			<div>
				 <a href="/addProduct" class="btn btn-warning">Add Product</a>
			</div>
			<div>
				<a href="/cart" class="btn btn-primary">View Cart</a>
			</div>
		</div>
	</nav>

	<!-- 🔥 Heading -->
	<div class="container text-center mt-4">
		<h1>Explore Premium Products</h1>
	</div>

	<!-- 🔥 Product Grid -->
	<div class="container mt-5">
		<div class="row">

			<!-- STATIC PRODUCTS (6 ITEMS) -->

			<div class="col-md-4 mb-4">
				<div class="card bg-dark text-white">
					<img
						src="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9"
						class="card-img-top">
					<div class="card-body">
						<h5>Smartphone</h5>
						<p>Latest 5G smartphone with AI camera</p>
						<h6>25,000</h6>
						<a href="#" class="btn btn-custom w-100">Add to Cart</a>
					</div>
				</div>
			</div>

			<div class="col-md-4 mb-4">
				<div class="card bg-dark text-white">
					<img
						src="https://images.unsplash.com/photo-1517336714731-489689fd1ca8"
						class="card-img-top">
					<div class="card-body">
						<h5>Laptop</h5>
						<p>High performance laptop for developers</p>
						<h6>75,000</h6>
						<a href="#" class="btn btn-custom w-100">Add to Cart</a>
					</div>
				</div>
			</div>

			<div class="col-md-4 mb-4">
				<div class="card bg-dark text-white">
					<img
						src="https://images.unsplash.com/photo-1518444028785-8d9f2d4bdf0c"
						class="card-img-top">
					<div class="card-body">
						<h5>Headphones</h5>
						<p>Noise cancellation wireless headphones</p>
						<h6>5,000</h6>
						<a href="#" class="btn btn-custom w-100">Add to Cart</a>
					</div>
				</div>
			</div>

			<div class="col-md-4 mb-4">
				<div class="card bg-dark text-white">
					<img
						src="https://images.unsplash.com/photo-1526170375885-4d8ecf77b99f"
						class="card-img-top">
					<div class="card-body">
						<h5>Camera</h5>
						<p>Professional DSLR camera</p>
						<h6>50,000</h6>
						<a href="#" class="btn btn-custom w-100">Add to Cart</a>
					</div>
				</div>
			</div>

			<div class="col-md-4 mb-4">
				<div class="card bg-dark text-white">
					<img
						src="https://images.unsplash.com/photo-1585386959984-a41552262c19"
						class="card-img-top">
					<div class="card-body">
						<h5>Smart Watch</h5>
						<p>Fitness tracking Smart Watch</p>
						<h6>3,500</h6>
						<a href="#" class="btn btn-custom w-100">Add to Cart</a>
					</div>
				</div>
			</div>

			<div class="col-md-4 mb-4">
				<div class="card bg-dark text-white">
					<img
						src="https://images.unsplash.com/photo-1505740420928-5e560c06d30e"
						class="card-img-top">
					<div class="card-body">
						<h5>Speaker</h5>
						<p>Portable Wireless speaker</p>
						<h6>2,000</h6>
						<a href="#" class="btn btn-custom w-100">Add to Cart</a>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>