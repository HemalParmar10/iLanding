<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta content="width=device-width, initial-scale=1.0" name="viewport">
<title>Electrician Services</title>
<meta name="description" content="">
<meta name="keywords" content="">

<!-- Favicons -->
<link href="assets/img/favicon.png" rel="icon">
<link href="assets/img/apple-touch-icon.png" rel="apple-touch-icon">

<!-- Fonts -->
<link href="https://fonts.googleapis.com" rel="preconnect">
<link href="https://fonts.gstatic.com" rel="preconnect" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100;0,300;0,400;0,500;0,700;0,900;1,100;1,300;1,400;1,500;1,700;1,900&family=Inter:wght@100;200;300;400;500;600;700;800;900&family=Nunito:ital,wght@0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap"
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
.btn-action {
	padding: 12px 35px;
	font-size: 17px;
	font-weight: 600;
}

.login-btn {
	display: inline-block;
	background: #0d6efd; /* same blue as Login */
	color: #ffffff;
	padding: 10px 35px;
	border-radius: 8px;
	font-size: 16px;
	font-weight: 600;
	text-decoration: none;
	transition: 0.3s ease-in-out;
}

.login-btn:hover {
	background: #0b5ed7;
	color: #ffffff;
}
</style>

</head>

<body>
	<header id="header" class="header d-flex align-items-center fixed-top">
		<div
			class="header-container container-fluid container-xl position-relative d-flex align-items-center justify-content-between">

			<a href="index.jsp"
				class="logo d-flex align-items-center me-auto me-xl-0"> <!-- Uncomment the line below if you also wish to use an image logo -->
				<!-- <img src="assets/img/logo.png" alt=""> -->
				<h1 class="sitename">iLanding</h1>
			</a>

			<nav id="navmenu" class="navmenu">
				<ul>
					<li><a href="#hero" class="active">Home</a></li>
					<li><a href="#about">About</a></li>
					<li><a href="#features">Features</a></li>
					<li><a href="#services">Services</a></li>
					<li><a href="#pricing">Subscription</a></li>
					<li class="dropdown"><a href="#"><span>Serviceman</span> <i
							class="bi bi-chevron-down toggle-dropdown"></i></a>
						<ul>
							<li><a href="ServicemanRegister.jsp">Serviceman Register</a></li>
							<li><a href="ServicemanLogin.jsp">Serviceman Login</a></li>
						</ul></li>
					<li class="dropdown"><a href="#"><span>Customer</span> <i
							class="bi bi-chevron-down toggle-dropdown"></i></a>
						<ul>
							<li><a href="CustomerRegister.jsp">Customer Register</a></li>
							<li><a href="CustomerLogin.jsp">Customer Login</a></li>
						</ul></li>
					<li><a href="#contact">Contact</a></li>
				</ul>
				<i class="mobile-nav-toggle d-xl-none bi bi-list"></i>
			</nav>

			<a class="btn-getstarted" href="index.jsp#about">Get Started</a>

		</div>
	</header>

	<main class="main">

		<div class="page-title light-background">
			<div class="container">
				<h1>Electrician Services</h1>
				<nav class="breadcrumbs">
					<ol>
						<li><a href="index.jsp">Home</a></li>
						<li class="current">Electrician</li>
					</ol>
				</nav>
			</div>
		</div>

		<section id="service-details" class="service-details section">
			<div class="container">
				<div class="row gy-5">

					<!-- LEFT SIDEBAR -->
					<div class="col-lg-4" data-aos="fade-up" data-aos-delay="100">

						<div class="service-box">
							<h4>Services List</h4>
							<div class="services-list">
								<a class="active"><i class="bi bi-arrow-right-circle"></i><span>Wiring
										& Installation</span></a> <a><i class="bi bi-arrow-right-circle"></i><span>Switchboard
										Repair</span></a> <a><i class="bi bi-arrow-right-circle"></i><span>Lighting
										Setup</span></a> <a><i class="bi bi-arrow-right-circle"></i><span>Appliance
										Fitting</span></a> <a><i class="bi bi-arrow-right-circle"></i><span>Electrical
										Safety Check</span></a>
							</div>
						</div>

						<div class="service-box">
							<h4>Download Info</h4>
							<div class="download-catalog">
								<a><i class="bi bi-filetype-pdf"></i><span>Electrician
										Brochure PDF</span></a> <a><i class="bi bi-file-earmark-word"></i><span>Electrician
										Brochure DOC</span></a>
							</div>
						</div>

						<div
							class="help-box d-flex flex-column justify-content-center align-items-center">
							<i class="bi bi-headset help-icon"></i>
							<h4>Need Help?</h4>
							<p class="d-flex align-items-center mt-2 mb-0">
								<i class="bi bi-telephone me-2"></i> <span>+91 98765
									43210</span>
							</p>
							<p class="d-flex align-items-center mt-1 mb-0">
								<i class="bi bi-envelope me-2"></i> <a
									href="mailto:support@example.com">support@example.com</a>
							</p>
						</div>

					</div>

					<!-- RIGHT CONTENT -->
					<div class="col-lg-8 ps-lg-5" data-aos="fade-up"
						data-aos-delay="200">
						<img src="assets/img/electrician_image.png"
							class="img-fluid services-img" alt="">
						<h3>Professional Electrical Repair & Installation</h3>
						<p>Get expert electrical services for your home or office
							including wiring, fault repair, lighting installation, and more.
							Our certified electricians ensure safety, reliability, and
							professional-quality work.</p>

						<ul>
							<li><i class="bi bi-check-circle"></i> Safe & certified
								electricians.</li>
							<li><i class="bi bi-check-circle"></i> Quick issue
								diagnosis.</li>
							<li><i class="bi bi-check-circle"></i> Guaranteed
								long-lasting solutions.</li>
						</ul>

						<p>We ensure all work is done according to safety standards,
							giving you reliable and hassle-free electrical maintenance.</p>

						<div class="text-center mt-4">
							<a href="book-appointment.jsp" class="login-btn"> Book
								Appointment </a>
						</div>
					</div>
				</div>
			</div>
		</section>

	</main>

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
				<!-- All the links in the footer should remain intact. -->
				<!-- You can delete the links only if you've purchased the pro version. -->
				<!-- Licensing information: https://bootstrapmade.com/license/ -->
				<!-- Purchase the pro version with working PHP/AJAX contact form: [buy-url] -->
				Designed by <a href="https://bootstrapmade.com/">BootstrapMade</a>
				Distributed By <a href="https://themewagon.com">ThemeWagon</a>
			</div>
		</div>

	</footer>

	<!-- Scroll Top -->
	<a href="#" id="scroll-top"
		class="scroll-top d-flex align-items-center justify-content-center"><i
		class="bi bi-arrow-up-short"></i></a>

	<!-- Vendor JS Files -->
	<script src="assets/vendor/bootstrap/js/bootstrap.bundle.min.js"></script>
	<script src="assets/vendor/php-email-form/validate.js"></script>
	<script src="assets/vendor/aos/aos.js"></script>
	<script src="assets/vendor/glightbox/js/glightbox.min.js"></script>
	<script src="assets/vendor/swiper/swiper-bundle.min.js"></script>
	<script src="assets/vendor/purecounter/purecounter_vanilla.js"></script>

	<!-- Main JS File -->
	<script src="assets/js/main.js"></script>
</body>
</html>