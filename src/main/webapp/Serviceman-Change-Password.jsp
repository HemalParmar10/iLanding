<%@page import="Model.ServicemanModel"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<title>Change Password</title>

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
	margin-top: 80px;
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
</style>
</head>

<body class="starter-page-page">
	<%
	ServicemanModel s = null;
	if (session.getAttribute("data") != null) {
		s = (ServicemanModel) session.getAttribute("data");
	} else {
		response.sendRedirect("Serviceman-Home.jsp");
	}
	%>

	<!-- ======= Header ======= -->
	<header id="header" class="header d-flex align-items-center fixed-top">
		<!-- Entire header kept same -->
		<div
			class="header-container container-fluid container-xl position-relative d-flex align-items-center justify-content-between">
			<a href="index.jsp"
				class="logo d-flex align-items-center me-auto me-xl-0">
				<h1 class="sitename">iLanding</h1>
			</a>

			<nav id="navmenu" class="navmenu">
				<ul>
					<li><a href="index.jsp#hero">Home</a></li>
					<li><a href="index.jsp#about">About</a></li>
					<li><a href="index.jsp#features">Features</a></li>
					<li><a href="index.jsp#services">Services</a></li>
					<li><a href="index.jsp#pricing">Pricing</a></li>
					<li class="dropdown"><a href="#"><span><%=s.getName()%></span>
							<i class="bi bi-chevron-down toggle-dropdown"></i></a>
						<ul>
							<li><a href="Serviceman-Profile.jsp">Your Profile</a></li>
							<li><a href="Serviceman-Change-Password.jsp">Change
									Password</a></li>
							<li><a href="Serviceman-Forgot-Password.jsp">Forgot
									Password</a></li>
							<li><a href="logout.jsp">Logout</a></li>
						</ul></li>
					<li><a href="index.jsp#contact">Contact</a></li>
				</ul>
				<i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
			</nav>

			<a class="btn-getstarted" href="index.jsp#about">Get Started</a>
		</div>
	</header>
	<!-- End Header -->

	<main class="main">
		<section id="change-password-section" class="section">
			<div class="container" data-aos="fade-up">
				<div class="form-card mx-auto col-lg-6 col-md-8">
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
					<h2>Change Password</h2>
					<form action="ServicemanController" method="post">
						<!-- Old Password -->
						<div class="mb-3 position-relative">
							<input name="email" id="name" type="hidden" class="form-control"
								value="<%=s.getEmail()%>"> <label for="oldPassword">Old
								Password:</label>
							<div class="input-group">
								<input type="password" class="form-control" id="oldPassword"
									name="oldPassword" placeholder="Enter old password" required>
								<button type="button" class="btn btn-outline-secondary"
									id="toggleOldPass" tabindex="-1">
									<i class="bi bi-eye" id="iconOld"></i>
								</button>
							</div>
						</div>

						<!-- New Password -->
						<div class="mb-3 position-relative">
							<label for="newPassword">New Password:</label>
							<div class="input-group">
								<input type="password" class="form-control" id="newPassword"
									name="newPassword" placeholder="Enter new password" required>
								<button type="button" class="btn btn-outline-secondary"
									id="toggleNewPass" tabindex="-1">
									<i class="bi bi-eye" id="iconNew"></i>
								</button>
							</div>
						</div>

						<!-- Confirm New Password -->
						<div class="mb-3 position-relative">
							<label for="confirmPassword">Confirm New Password:</label>
							<div class="input-group">
								<input type="password" class="form-control" id="confirmPassword"
									name="confirmPassword" placeholder="Confirm new password"
									required>
								<button type="button" class="btn btn-outline-secondary"
									id="toggleConfirmPass" tabindex="-1">
									<i class="bi bi-eye" id="iconConfirm"></i>
								</button>
							</div>
						</div>

						<div class="text-center mt-3">
							<button type="submit" name="action" value="change Password">Change
								Password</button>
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
				<div class="col-lg-4 col-md-6 footer-about">
					<a href="index.jsp" class="logo d-flex align-items-center"> <span
						class="sitename">iLanding</span>
					</a>
					<div class="footer-contact pt-3">
						<p>A108 Adam Street</p>
						<p>New York, NY 535022</p>
						<p class="mt-3">
							<strong>Phone:</strong> <span>+1 5589 55488 55</span>
						</p>
						<p>
							<strong>Email:</strong> <span>info@example.com</span>
						</p>
					</div>
					<div class="social-links d-flex mt-4">
						<a href=""><i class="bi bi-twitter-x"></i></a> <a href=""><i
							class="bi bi-facebook"></i></a> <a href=""><i
							class="bi bi-instagram"></i></a> <a href=""><i
							class="bi bi-linkedin"></i></a>
					</div>
				</div>

				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Useful Links</h4>
					<ul>
						<li><a href="#">Home</a></li>
						<li><a href="#">About us</a></li>
						<li><a href="#">Services</a></li>
						<li><a href="#">Terms of service</a></li>
						<li><a href="#">Privacy policy</a></li>
					</ul>
				</div>

				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Our Services</h4>
					<ul>
						<li><a href="#">Web Design</a></li>
						<li><a href="#">Web Development</a></li>
						<li><a href="#">Product Management</a></li>
						<li><a href="#">Marketing</a></li>
						<li><a href="#">Graphic Design</a></li>
					</ul>
				</div>

				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Hic solutasetp</h4>
					<ul>
						<li><a href="#">Molestiae accusamus iure</a></li>
						<li><a href="#">Excepturi dignissimos</a></li>
						<li><a href="#">Suscipit distinctio</a></li>
						<li><a href="#">Dilecta</a></li>
						<li><a href="#">Sit quas consectetur</a></li>
					</ul>
				</div>

				<div class="col-lg-2 col-md-3 footer-links">
					<h4>Nobis illum</h4>
					<ul>
						<li><a href="#">Ipsam</a></li>
						<li><a href="#">Laudantium dolorum</a></li>
						<li><a href="#">Dinera</a></li>
						<li><a href="#">Trodelas</a></li>
						<li><a href="#">Flexo</a></li>
					</ul>
				</div>
			</div>
		</div>

		<div class="container copyright text-center mt-4">
			<p>
				© <span>Copyright</span> <strong class="px-1 sitename">iLanding</strong>
				<span>All Rights Reserved</span>
			</p>
			<div class="credits">
				Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
				Distributed By <a href="https://themewagon.com">ThemeWagon</a>
			</div>
		</div>
	</footer>
	<!-- End Footer -->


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
		function setupToggle(btnId, inputId, iconId) {
			const btn = document.getElementById(btnId);
			const input = document.getElementById(inputId);
			const icon = document.getElementById(iconId);

			btn.addEventListener("click", function(e) {
				e.preventDefault();
				if (input.type === "password") {
					input.type = "text";
					icon.classList.remove("bi-eye");
					icon.classList.add("bi-eye-slash");
				} else {
					input.type = "password";
					icon.classList.remove("bi-eye-slash");
					icon.classList.add("bi-eye");
				}
			});
		}

		setupToggle("toggleOldPass", "oldPassword", "iconOld");
		setupToggle("toggleNewPass", "newPassword", "iconNew");
		setupToggle("toggleConfirmPass", "confirmPassword", "iconConfirm");
	</script>
</body>
</html>