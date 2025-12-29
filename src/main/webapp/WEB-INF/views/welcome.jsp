<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<!doctype html>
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

html, body {
	height: 100%;
	margin: 0;
}

body {
	display: flex;
	flex-direction: column;
}

section {
	flex: 1;
}

footer {
	background-color: #f8f9fa;
	padding: 10px 0;
}
</style>

</head>

<body>

	<!-- Navbar -->

	<jsp:include page="/WEB-INF/views/common/navbar.jsp" />

	<!-- End Navbar -->


	<!-- Section Content -->

	<section class="mt-5">
		<div class="container">
			<div class="row justify-content-center">
				<div class="col-md-6">
					<div class="card shadow-lg">
						<div class="card-body text-center">

							<h2 class="mb-3 text-success">Welcome</h2>

							<h4 class="text-dark">
								Hello, <span class="font-weight-bold text-primary">
									${sessionScope.loggedInEmp.name} </span>
							</h4>

							<p class="mt-3 text-muted">You have successfully logged in to
								the Employee Web Application.</p>

						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- End Section  -->


	<!-- 	footer -->
	<footer class="text-center text-muted mt-5"> © 2025-26
		Employee Web-App | Developed by Tarun Sahu </footer>

	<!-- 	footer End -->

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"
		integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ho+j7jyWK8fNQe+A12Hb8AhRq26LrZ/JpcUGGOn+Y7RsweNrtN/tE3MoK7ZeZDyx"
		crossorigin="anonymous"></script>

</body>

</html>