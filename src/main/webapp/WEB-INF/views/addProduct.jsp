<!DOCTYPE html>
<html>
<head>
<title>Add Product</title>

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

<style>
body {
	background: linear-gradient(to right, #000428, #004e92);
}

.card {
	border-radius: 20px;
	animation: fadeIn 1s ease-in-out;
}

@
keyframes fadeIn {
	from {opacity: 0;
	transform: translateY(30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}
}
</style>
</head>

<body>

	<div class="container mt-5">
		<div class="card p-4 shadow-lg">

			<h2 class="text-center mb-4">Add Product</h2>

			<form action="saveProduct" method="post">

				<input type="text" name="productName" class="form-control mb-3"
					placeholder="Product Name" required> <input type="number"
					name="price" class="form-control mb-3" placeholder="Price" required>

				<textarea name="description" class="form-control mb-3"
					placeholder="Description"></textarea>

				<button class="btn btn-primary w-100">Save Product</button>

			</form>

		</div>
	</div>

</body>
</html>