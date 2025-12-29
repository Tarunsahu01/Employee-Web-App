<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!doctype html>
<%@page isELIgnored="false"%>

<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport"
	content="width=device-width, initial-scale=1, shrink-to-fit=no">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css"
	integrity="sha384-TX8t27EcRE3e/ihU7zmQxVncDAy5uIKz4rEkgIXeMed4M0jlfIDPvg6uqKI2xXr2"
	crossorigin="anonymous">

<title>Employee Web-App</title>

<style>
body {
	background-color: #f5f5f5;
}

.navbar-nav .nav-link {
	font-size: 17px;
}

.navbar-brand {
	font-size: 24px;
	font-weight: 500;
}

.bg-primary {
	background-color: #3f51b5 !important;
}

.card {
	border-radius: 10px;
}
</style>

</head>

<body>

	<!-- Navbar -->

	<nav class="navbar navbar-expand-lg navbar-dark bg-light bg-primary">

		<a class="navbar-brand" href="${pageContext.request.contextPath}/home">Employee
			Web-App</a>
		<button class="navbar-toggler" type="button" data-toggle="collapse"
			data-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav ml-auto text-uppercase">
				<li class="nav-item active"><a class="nav-link"
					href="${pageContext.request.contextPath}/home">Home <span
						class="sr-only">(current)</span></a></li>
				<li class="nav-item"><a class="nav-link"
					href="${pageContext.request.contextPath}/register">Register</a></li>
				<li class="nav-item"><a class="nav-link"
					href="${pageContext.request.contextPath}/login">Login</a></li>
			</ul>

		</div>
	</nav>

	<!-- End Navbar -->


	<!-- Section Content -->

	<section class="mt-5">
		<div class="container">
			<div class="row justify-content-center">
				<div class="col-md-8">
					<div class="card ">
						<div class="card-body text-center">

							<h1 class="text-primary mb-3">Welcome to Employee Web
								Application</h1>

							<p class="lead text-muted">A simple and secure platform for
								employee registration and login.</p>

						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- End Section  -->


	<footer class="text-center text-muted mt-5"> © 2025 Employee
		Web-App | Developed by Tarun Sahu </footer>


	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"
		integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ho+j7jyWK8fNQe+A12Hb8AhRq26LrZ/JpcUGGOn+Y7RsweNrtN/tE3MoK7ZeZDyx"
		crossorigin="anonymous"></script>

</body>

</html>