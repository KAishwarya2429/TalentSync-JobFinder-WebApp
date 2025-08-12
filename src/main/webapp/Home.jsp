<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>TalentSync | Empower Your Career</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<!-- Animate.css -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />
<!-- Bootstrap Icons -->
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" />

<style>
:root {
	--linkedin-blue: #0A66C2;
	--linkedin-blue-dark: #004182;
	--linkedin-light: #E6F0FF;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #fff;
	scroll-behavior: smooth;
}

/* Navbar */
.navbar {
	background-color: var(--linkedin-light);
	box-shadow: 0 2px 5px rgba(10, 102, 194, 0.2);
}

.navbar-brand {
	font-weight: 700;
	color: var(--linkedin-blue);
	font-size: 1.8rem;
}

.navbar-brand:hover {
	color: var(--linkedin-blue-dark);
	text-decoration: none;
}

.nav-link {
	color: #333 !important;
	font-weight: 600;
	margin-right: 1rem;
	transition: color 0.3s ease;
}

.nav-link:hover {
	color: var(--linkedin-blue);
	text-decoration: underline;
}

/* Buttons - All LinkedIn Blue */
.btn-linkedin {
	background-color: var(--linkedin-blue);
	border: none;
	color: #fff;
	font-weight: 600;
	border-radius: 50px;
	padding: 0.6rem 2.2rem;
	transition: background-color 0.3s ease;
	box-shadow: 0 4px 8px rgba(10, 102, 194, 0.3);
}

.btn-linkedin:hover, .btn-linkedin:focus {
	background-color: var(--linkedin-blue-dark);
	color: #fff;
	box-shadow: 0 6px 12px rgba(10, 102, 194, 0.6);
	text-decoration: none;
}

/* Outline variant */
.btn-outline-linkedin {
	color: var(--linkedin-blue);
	border: 2px solid var(--linkedin-blue);
	background-color: transparent;
	font-weight: 600;
	border-radius: 50px;
	padding: 0.6rem 2.2rem;
	transition: all 0.3s ease;
}

.btn-outline-linkedin:hover, .btn-outline-linkedin:focus {
	background-color: var(--linkedin-blue);
	color: white;
	border-color: var(--linkedin-blue);
	box-shadow: 0 6px 12px rgba(10, 102, 194, 0.6);
}

/* Hero Section */
.hero {
	background: linear-gradient(135deg, #e6f0ff, #d0dfff);
	padding: 8rem 0 6rem;
	text-align: center;
	color: var(--linkedin-blue-dark);
	position: relative;
	overflow: hidden;
}

.hero h1 {
	font-size: 3.4rem;
	font-weight: 800;
	margin-bottom: 1rem;
	letter-spacing: -0.03em;
}

.hero p {
	font-size: 1.25rem;
	color: #333;
	margin-bottom: 2.5rem;
	max-width: 600px;
	margin-left: auto;
	margin-right: auto;
}

/* Animated hero image */
.hero-img {
	max-width: 320px;
	margin: 0 auto 2rem;
	filter: drop-shadow(0 5px 10px rgba(10, 102, 194, 0.2));
}

/* Services Cards */
.card {
	border-radius: 15px;
	box-shadow: 0 10px 20px rgba(0, 0, 0, 0.05);
	transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.card:hover {
	transform: translateY(-8px);
	box-shadow: 0 14px 28px rgba(10, 102, 194, 0.3);
}

.card h5 {
	color: var(--linkedin-blue);
	font-weight: 700;
}

.card p {
	color: #444;
}

.card .bi {
	font-size: 2.5rem;
	margin-bottom: 15px;
	color: var(--linkedin-blue);
}

/* Footer */
footer {
	background-color: var(--linkedin-light);
	padding: 1.25rem 0;
	text-align: center;
	color: #555;
	font-weight: 500;
	font-size: 0.9rem;
	box-shadow: inset 0 1px 0 #b5d1ff;
}

footer a:hover {
	text-decoration: underline;
	color: #0056b3;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg sticky-top">
		<div class="container">
			<a class="navbar-brand" href="#"> <i class="bi bi-briefcase-fill"></i>
				TalentSync
			</a>
			<button class="navbar-toggler" type="button"
				data-bs-toggle="collapse" data-bs-target="#navbarNav"
				aria-controls="navbarNav" aria-expanded="false"
				aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>
			<div class="collapse navbar-collapse justify-content-end"
				id="navbarNav">
				<ul class="navbar-nav">
					<li class="nav-item"><a class="nav-link" href="solutions.jsp">Solutions</a></li>
					<li class="nav-item"><a class="nav-link" href="careers.jsp">Careers</a></li>
					<li class="nav-item"><a class="nav-link" href="about.jsp">About</a></li>
					<li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
				</ul>
			</div>
		</div>
	</nav>

	<!-- Hero Section -->
	<section class="hero">
		<img src="https://cdn-icons-png.flaticon.com/512/1006/1006556.png"
			alt="IT Job Finder"
			class="img-fluid rounded animate__animated animate__fadeInLeft"
			loading="lazy" />

		<h1 class="animate__animated animate__fadeInDown animate__delay-1s">
			Empowering Every Jobseeker & Recruiter</h1>
		<p class="animate__animated animate__fadeInDown animate__delay-2s">
			Streamline hiring, simplify job search, and make smarter career
			moves—all in one place.</p>
		<div
			class="d-flex justify-content-center gap-3 animate__animated animate__fadeInUp animate__delay-3s">
			<a href="Login.jsp" class="btn btn-linkedin">Jobseeker
				Login</a> <a href="Recruiter_Login.jsp"
				class="btn btn-outline-linkedin">Recruiter Login</a> 
		</div>
	</section>

	<section id="solutions" class="py-5 container">
		<h2 class="text-center mb-5 fw-bold text-primary">TalentSync
			Services</h2>
		<div class="row g-4">
			<div class="col-md-4">
				<div
					class="card p-4 text-center h-100 animate__animated animate__zoomIn">
					<i class="bi bi-magic text-primary"></i>
					<h5>Smart Job Match</h5>
					<p>Our AI matches you with relevant jobs based on skills,
						preferences, and goals.</p>
				</div>
			</div>
			<div class="col-md-4">
				<div
					class="card p-4 text-center h-100 animate__animated animate__zoomIn animate__delay-1s">
					<i class="bi bi-speedometer2 text-primary"></i>
					<h5>Dashboard Insights</h5>
					<p>Real-time analytics and status tracking of job applications.</p>
				</div>
			</div>
			<div class="col-md-4">
				<div
					class="card p-4 text-center h-100 animate__animated animate__zoomIn animate__delay-2s">
					<i class="bi bi-people text-primary"></i>
					<h5>Recruiter Network</h5>
					<p>Connect directly with verified recruiters and employers.</p>
				</div>
			</div>
		</div>
	</section>

	<section id="careers" class="bg-light py-5">
		<div class="container">
			<h2 class="text-center mb-4 text-primary fw-bold">Kickstart Your
				Career</h2>
			<p class="text-center mx-auto mb-4"
				style="max-width: 720px; color: #444;">Whether you're a fresh
				graduate or an experienced professional, we have tools and
				opportunities tailored just for you.</p>
			<div class="text-center">
				<a href="SignUp.jsp" class="btn btn-linkedin btn-lg"><i
					class="bi bi-person-plus-fill"></i> Sign Up Now</a>
			</div>
		</div>
	</section>
	<section id="about" class="container py-5">
		<h2 class="text-center mb-5 fw-bold text-primary">About JobFinder</h2>
		<div class="row align-items-center">
			<div class="col-md-6">
				<img src="https://cdn-icons-png.flaticon.com/512/899/899853.png"
					alt="About JobFinder"
					class="img-fluid rounded animate__animated animate__fadeInLeft"
					loading="lazy" />
			</div>
			<div class="col-md-6">
				<p style="font-size: 1.1rem; color: #444;">JobFinder is a
					cutting-edge platform that bridges the gap between job seekers and
					recruiters. Our mission is to simplify recruitment and empower
					careers through technology.</p>
				<a href="contact.jsp" class="btn btn-outline-linkedin mt-3"><i
					class="bi bi-envelope-fill"></i> Contact Us</a>
			</div>
		</div>
	</section>
	<section id="contact"
		class="bg-light py-5 d-flex flex-column align-items-center">
		<h2 class="mb-4 text-primary fw-bold">Get in Touch</h2>
		<p class="mb-4 text-center" style="max-width: 600px; color: #555;">
			Have questions or want to collaborate? Reach out to us anytime.</p>
		<a href="mailto:support@jobfinder.com" class="btn btn-linkedin btn-lg"><i
			class="bi bi-envelope-paper"></i> Email Support</a>
	</section>
	<footer
		style="background-color: #f8f9fa; padding: 20px; text-align: center; font-size: 14px; border-top: 1px solid #ddd;">
		&copy; 2025 JobFinder. All rights reserved. | <a href="term.jsp"
			style="color: #007bff; text-decoration: none;">Terms & Policies</a>
	</footer>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
