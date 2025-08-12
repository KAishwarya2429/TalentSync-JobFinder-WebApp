<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>My Posts | Recruiter</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap & Icons -->
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
body {
	background-color: #f3f2ef;
	font-family: 'Segoe UI', sans-serif;
}

.navbar {
	padding: 10px 20px;
}

.navbar-brand {
	font-weight: bold;
	color: #0073b1 !important;
}

.navbar-nav .nav-link {
	color: #555;
	font-weight: 500;
}

.navbar-nav .nav-link i {
	font-size: 1.4rem;
}

.navbar-nav .nav-link:hover {
	color: #0073b1;
}

.card-post {
	background-color: #fff;
	padding: 20px;
	margin-bottom: 20px;
	border-radius: 12px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.08);
}

.card-post h5 {
	color: #0a66c2;
}

.card-post p {
	font-size: 1rem;
	color: #333;
}

.card-post img {
	max-width: 100%;
	border-radius: 8px;
	margin-top: 10px;
}

.btn-view {
	background-color: #0a66c2;
	color: white;
	margin-right: 10px;
}

.btn-view:hover {
	background-color: #004182;
}

.btn-delete {
	background-color: #dc3545;
	color: white;
}

.btn-delete:hover {
	background-color: #bb2d3b;
}
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
	<a class="navbar-brand" href="recruiter_dashboard.jsp">JobFinder</a>
	<ul class="navbar-nav ml-auto">
		<li class="nav-item mx-2">
			<a class="nav-link" href="recruiter_dashboard.jsp">
				<i class="bi bi-house-door-fill"></i><br><small>Home</small>
			</a>
		</li>
		<li class="nav-item mx-2">
			<a class="nav-link active" href="RecruiterNewPost.jsp">
				<i class="bi bi-plus-square-fill"></i><br><small>Posts</small>
			</a>
		</li>
		<li class="nav-item mx-2 dropdown">
			<a class="nav-link dropdown-toggle" href="#" id="navbarDropdown" role="button" data-toggle="dropdown">
				<i class="bi bi-person-circle"></i><br><small>Me</small>
			</a>
			<div class="dropdown-menu dropdown-menu-right">
				<a class="dropdown-item" href="#">Profile</a>
				<a class="dropdown-item" href="#">Settings</a>
				<div class="dropdown-divider"></div>
				<a class="dropdown-item" href="RecruiterLogout.jsp">Logout</a>
			</div>
		</li>
	</ul>
</nav>

<!-- Posted Content -->
<div class="container mt-4 mb-5">
	<h4 class="mb-4 text-center text-primary">Your Recent Posts</h4>

	<!-- Post Card -->
	<div class="card-post">
		<h5>Looking for a Skilled Java Developer in Pune</h5>
		<p>We’re hiring at Infosys for a Java Developer role. Min 2 years experience, great team environment. Apply now!</p>
		<img src="images/java-post.jpg" alt="Post Image" />
		<div class="mt-3 text-right">
			<button class="btn btn-view btn-sm">View</button>
			<button class="btn btn-delete btn-sm">Delete</button>
		</div>
	</div>

	<!-- Second Post (optional demo) -->
	<div class="card-post">
		<h5>Frontend Developer (React) Needed - Remote Option</h5>
		<p>Join our startup! We're looking for someone creative with React.js skills. Remote work possible. #Hiring</p>
		<!-- Optional: no image -->
		<div class="mt-3 text-right">
			<button class="btn btn-view btn-sm">View</button>
			<button class="btn btn-delete btn-sm">Delete</button>
		</div>
	</div>
</div>

<!-- Bootstrap JS -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
