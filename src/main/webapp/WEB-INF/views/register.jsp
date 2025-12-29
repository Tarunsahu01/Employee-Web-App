<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page isELIgnored="false"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>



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
html {
	scrollbar-width: none;
}

::-webkit-scrollbar {
	display: none;
}

body {
	background-color: #f5f5f5;
	padding-top: 70px;
	-ms-overflow-style: none;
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

.my-card {
	padding: 20px;
	background: #ffffff;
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

	<nav
		class="navbar navbar-expand-lg navbar-dark bg-light bg-primary fixed-top">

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
				<li class="nav-item "><a class="nav-link"
					href="${pageContext.request.contextPath}/home">Home </a></li>
				<c:if test="${empty sessionScope.loggedInEmp}">
					<li class="nav-item active"><a class="nav-link"
						href="${pageContext.request.contextPath}/register">Register</a></li>
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/login">Login</a></li>
				</c:if>

				<c:if test="${not empty sessionScope.loggedInEmp}">
					<li class="nav-item"><a class="nav-link"
						href="${pageContext.request.contextPath}/welcome"> Welcome </a></li>
					<li class="nav-item"><a
						class="nav-link text-danger font-weight-bold"
						href="${pageContext.request.contextPath}/logout"> Logout </a></li>
				</c:if>
			</ul>

		</div>
	</nav>

	<!-- End Navbar -->


	<!-- Section Area -->
	<section>
		<div class="container">
			<div class="row">
				<div class="col-md-8 offset-md-2">
					<div class="card mt-2 shadow-sm">
						<div class="card-header bg-white py-2">
							<h3 class="text-center mb-0">Register here</h3>
						</div>
						<div class="card-body py-2">
							<form action="registerForm" method="post">

								<div class="form-group mb-2">
									<label class="mb-0">Name</label> <input type="text" name="name"
										value="${employee.name}" placeholder="Full Name"
										class="form-control form-control-sm <c:if test='${not empty errors}'><c:forEach items='${errors}' var='err'><c:if test='${err.field eq "name"}'>is-invalid</c:if></c:forEach></c:if>">
									<c:forEach items="${errors}" var="err">
										<c:if test="${err.field eq 'name'}">
											<div class="invalid-feedback">${err.defaultMessage}</div>
										</c:if>
									</c:forEach>
								</div>

								<div class="row">
									<div class="col-md-6">
										<div class="form-group mb-2">
											<label class="mb-0">Date of Birth</label> <input type="date"
												class="form-control form-control-sm" name="dob"
												value="${employee.dob}" required>
										</div>
									</div>
									<div class="col-md-6">
										<div class="form-group mb-2">
											<label class="mb-0 d-block">Gender</label>
											<div class="pt-1">
												<div class="form-check form-check-inline">
													<input class="form-check-input" type="radio" name="gender"
														id="genderMale" value="Male"
														${employee.gender == 'Male' ? 'checked' : ''}> <label
														class="form-check-label" for="genderMale">Male</label>
												</div>
												<div class="form-check form-check-inline">
													<input class="form-check-input" type="radio" name="gender"
														id="genderFemale" value="Female"
														${employee.gender == 'Female' ? 'checked' : ''}> <label
														class="form-check-label" for="genderFemale">Female</label>
												</div>
											</div>
										</div>
									</div>
								</div>

								<div class="form-group mb-2">
									<label class="mb-0">Address</label> <input type="text"
										class="form-control form-control-sm" name="address"
										value="${employee.address}" placeholder="Street Address"
										required>
								</div>

								<div class="row">
									<div class="col-md-6">
										<div class="form-group mb-2">
											<label class="mb-0">City</label> <input type="text"
												class="form-control form-control-sm" name="city"
												value="${employee.city}" placeholder="City" required>
										</div>
									</div>
									<div class="col-md-6">
										<div class="form-group mb-2">
											<label class="mb-0">State</label> <input type="text"
												class="form-control form-control-sm" name="state"
												value="${employee.state}" placeholder="State" required>
										</div>
									</div>
								</div>

								<div class="row">
									<div class="col-md-6">
										<div class="form-group mb-2">
											<label class="mb-0">LoginID</label> <input type="text"
												name="loginId" value="${employee.loginId}"
												placeholder="Username"
												class="form-control form-control-sm<c:if test='${not empty errorMsg}'> is-invalid </c:if>
					           <c:forEach items='${errors}' var='err'>
					               <c:if test='${err.field eq "loginId"}'> is-invalid </c:if>
					           </c:forEach>">

								<c:forEach items="${errors}" var="err">
									<c:if test="${err.field eq 'loginId'}">
										<div class="invalid-feedback">${err.defaultMessage}</div>
									</c:if>
								</c:forEach>

								<!-- Business error -->
								<c:if test="${not empty errorMsg}">
									<div class="invalid-feedback">${errorMsg}</div>
								</c:if>
										</div>
									</div>
									<div class="col-md-6">
										<div class="form-group mb-2">
											<label class="mb-0">Password</label> <input type="password"
												name="password" placeholder="Password"
												class="form-control form-control-sm <c:forEach items='${errors}' var='err'>
					               <c:if test='${err.field eq "password"}'> is-invalid </c:if>
					           </c:forEach>">

											<c:forEach items="${errors}" var="err">
												<c:if test="${err.field eq 'password'}">
													<div class="invalid-feedback">${err.defaultMessage}</div>
												</c:if>
											</c:forEach>
										</div>
									</div>
								</div>

								<div class="text-center mt-3">
									<button type="submit" class="btn btn-primary btn-sm px-4">Submit</button>
									<button type="reset" class="btn btn-warning btn-sm px-4">Reset</button>
								</div>

							</form>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- End Section Area -->


	<footer class="text-center text-muted mt-5"> © 2025-26
		Employee Web-App | Developed by Tarun Sahu </footer>

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"
		integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
		crossorigin="anonymous"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ho+j7jyWK8fNQe+A12Hb8AhRq26LrZ/JpcUGGOn+Y7RsweNrtN/tE3MoK7ZeZDyx"
		crossorigin="anonymous"></script>

</body>

</html>