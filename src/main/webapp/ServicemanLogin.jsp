<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<title>Serviceman Login</title>

<!-- Favicons -->
<link href="assets/img/favicon.png" rel="icon">
<link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

<!-- Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect">
<link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&family=Nunito:wght@400;600;700&display=swap"
	rel="stylesheet">

<!-- Vendor CSS Files -->
<link href="assets/vendor/bootstrap/css/bootstrap.min.css"
	rel="stylesheet">
<link href="assets/vendor/bootstrap-icons/bootstrap-icons.css"
	rel="stylesheet">
<link href="assets/vendor/aos/aos.css" rel="stylesheet">
<link href="assets/vendor/glightbox/css/glightbox.min.css"
	rel="stylesheet">
<link href="assets/vendor/swiper/swiper-bundle.min.css" rel="stylesheet">

<!-- Main CSS File -->
<link href="assets/css/main.css" rel="stylesheet">

<style>
body {
	font-family: 'Nunito', sans-serif;
	background-color: #f2f4f8;
}

.form-card {
	background: #fff;
	border-radius: 15px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
	padding: 30px;
	margin-top: 80px; /* Added more top spacing like registration page */
}

.form-card h2 {
	text-align: center;
	color: #007bff;
	font-weight: 700;
	margin-bottom: 25px;
}

button {
	background-color: #007bff;
	color: #fff;
	border: none;
	padding: 10px 25px;
	border-radius: 8px;
	font-size: 16px;
	font-weight: 600;
	transition: 0.3s;
}

button:hover {
	background-color: #0056b3;
}

label {
	font-weight: 600;
	color: #333;
}

input {
	border-radius: 8px !important;
}

.login-link {
	text-align: center;
	margin-top: 15px;
}

.login-link a {
	color: #007bff;
	text-decoration: none;
	font-weight: 600;
}

.login-link a:hover {
	text-decoration: underline;
}

@media ( max-width : 768px) {
	.form-card {
		padding: 20px;
		margin-top: 60px; /* Ensure spacing on mobile too */
	}
}
</style>
</head>

<body class="starter-page-page">

	<!-- ======= Header ======= -->
	<header id="header" class="header d-flex align-items-center fixed-top">
		<div
			class="header-container container-fluid container-xl position-relative d-flex align-items-center justify-content-between">
			<a href="index.jsp"
				class="logo d-flex align-items-center me-auto me-xl-0">
				<h1 class="sitename">iLanding</h1>
			</a>

			<nav id="navmenu" class="navmenu">
				<ul>
					<li><a href="#hero">Home</a></li>
					<li><a href="#about">About</a></li>
					<li><a href="#features">Features</a></li>
					<li><a href="#services">Services</a></li>
					<li><a href="#pricing">Pricing</a></li>
					<li class="dropdown"><a href="#"><span>Serviceman</span> <i
							class="bi bi-chevron-down toggle-dropdown"></i></a>
						<ul>
							<li><a href="ServicemanRegister.jsp">Serviceman Register</a></li>
							<li><a href="ServicemanLogin.jsp">Serviceman Login</a></li>
						</ul></li>
					<li><a href="#contact">Contact</a></li>
				</ul>
				<i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
			</nav>

			<a class="btn-getstarted" href="index.jsp#about">Get Started</a>
		</div>
	</header>
	<!-- End Header -->

	<main class="main">

		<!-- Login Section -->
		<section id="starter-section" class="starter-section section">
			<div class="container" data-aos="fade-up">
				<div class="form-card mx-auto col-lg-6 col-md-8">
					<h2>Serviceman Login</h2>
					<%
					String msg = (String) request.getAttribute("msg");
					if (msg != null) {
					%>
					<div class="section-title text-center">
						<h4><%=msg%></h4>
					</div>
					<%
					}
					%>
					<form action="ServicemanController" method="post">

						<div class="mb-3">
							<label for="email">Email:</label> <input type="email"
								class="form-control" id="email" name="email"
								placeholder="Enter your email" required>
						</div>

						<!-- Password with Show/Hide toggle -->
						<div class="mb-3 position-relative">
							<label for="password">Password:</label>
							<div class="input-group">
								<input type="password" class="form-control" id="password"
									name="password" placeholder="Enter your password" required>
								<button type="button" class="btn btn-outline-secondary"
									id="togglePassword" tabindex="-1">
									<i class="bi bi-eye" id="toggleIcon"></i>
								</button>
							</div>
						</div>

						<div class="text-center">
							<button type="submit" name="action" value="login">Login</button>
						</div>

						<div class="login-link">
							<p>
								Don’t have an account? <a href="ServicemanRegister.jsp">Register
									here</a>
							</p>
						</div>

					</form>
				</div>
			</div>
		</section>
	</main>

	<!-- ======= Footer ======= -->
	<footer id="footer" class="footer">

		<div class="container footer-top">
			<div class="row gy-4">

				<!-- About / Brand Section -->
				<div class="col-lg-4 col-md-6 footer-about">
					<a href="index.jsp" class="logo d-flex align-items-center"> <span
						class="sitename">iLanding</span>
					</a>
					<div class="footer-contact pt-3">
						<p>Your trusted platform for booking skilled and verified
							technicians for home and commercial needs. We connect customers
							with trained professionals for reliable, fast, and transparent
							service delivery.</p>

						<p class="mt-3">
							<strong>Support:</strong> <span>+91 99999 99999</span>
						</p>
						<p>
							<strong>Email:</strong> <span>support@serviceconnect.com</span>
						</p>
					</div>

					<div class="social-links d-flex mt-4">
						<a href="#"><i class="bi bi-twitter-x"></i></a> <a href="#"><i
							class="bi bi-facebook"></i></a> <a href="#"><i
							class="bi bi-instagram"></i></a> <a href="#"><i
							class="bi bi-linkedin"></i></a>
					</div>
				</div>

				<!-- Useful Links -->
				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Useful Links</h4>
					<ul>
						<li><a href="index.jsp">Home</a></li>
						<li><a href="#about">About Us</a></li>
						<li><a href="#services">Services</a></li>
						<li><a href="#">Terms & Conditions</a></li>
						<li><a href="#">Privacy Policy</a></li>
					</ul>
				</div>

				<!-- Services (As You Already Edited) -->
				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Our Services</h4>
					<ul>
						<li><a href="electrician-services.jsp">Electrician
								Services</a></li>
						<li><a href="plumber-services.jsp">Plumber Services</a></li>
						<li><a href="mechanic-services.jsp">Mechanic Services</a></li>
						<li><a href="carpenter-services.jsp">Carpenter Services</a></li>
					</ul>
				</div>

				<!-- Customer Support -->
				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Customer Support</h4>
					<ul>
						<li><a href="#">Help & FAQs</a></li>
						<li><a href="#">How Booking Works</a></li>
						<li><a href="#">Refund Policy</a></li>
						<li><a href="#">Report an Issue</a></li>
						<li><a href="#">Safety Guidelines</a></li>
					</ul>
				</div>

				<!-- For Servicemen -->
				<div class="col-lg-2 col-md-3 footer-links">
					<h4>For Servicemen</h4>
					<ul>
						<li><a href="#">Join as a Partner</a></li>
						<li><a href="#">Training Program</a></li>
						<li><a href="#">Verification Process</a></li>
						<li><a href="#">Earnings & Payments</a></li>
						<li><a href="#">Support Center</a></li>
					</ul>
				</div>

			</div>
		</div>

		<div class="container copyright text-center mt-4">
			<p>
				© <span>2025</span> <strong class="px-1 sitename">iLanding</strong>
				<span>All Rights Reserved</span>
			</p>
			<div class="credits">Designed and Developed for Smart
				Home-Service Management</div>
		</div>

	</footer>

	<!-- Scroll Top -->
	<a href="#" id="scroll-top"
		class="scroll-top d-flex align-items-center justify-content-center">
		<i class="bi bi-arrow-up-short"></i>
	</a>

	<!-- Vendor JS Files -->
	<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="assets/vendor/php-email-form/validate.js"></script>
	<script src="assets/vendor/aos/aos.js"></script>
	<script src="assets/vendor/glightbox/js/glightbox.min.js"></script>
	<script src="assets/vendor/swiper/swiper-bundle.min.js"></script>
	<script src="assets/vendor/purecounter/purecounter_vanilla.js"></script>
	<script src="assets/js/main.js"></script>

	<!-- Show/Hide Password Script -->
	<script>
		document.getElementById("togglePassword").addEventListener("click",
				function() {
					const passwordInput = document.getElementById("password");
					const icon = document.getElementById("toggleIcon");
					if (passwordInput.type === "password") {
						passwordInput.type = "text";
						icon.classList.remove("bi-eye");
						icon.classList.add("bi-eye-slash");
					} else {
						passwordInput.type = "password";
						icon.classList.remove("bi-eye-slash");
						icon.classList.add("bi-eye");
					}
				});
	</script>

</body>
</html>
