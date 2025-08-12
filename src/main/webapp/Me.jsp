<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
	<meta charset="UTF-8" />
	<meta name="viewport" content="width=device-width, initial-scale=1" />
	<title>Me | JobFinder</title>

	<!-- Bootstrap 5.3 CSS -->
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
	<link rel="stylesheet"
		href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" />

	<style>
		body {
			background-color: #f3f6f8;
			font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
		}

		.navbar-brand {
			font-weight: 700;
			font-size: 1.6rem;
			color: #0a66c2 !important;
		}

		.profile-cover {
			width: 100%;
			height: 220px;
			object-fit: cover;
			border-radius: 0.5rem 0.5rem 0 0;
			position: relative;
			filter: brightness(0.85);
		}

		.cover-container {
			position: relative;
			margin-bottom: -60px;
		}

		.profile-image-container {
			position: absolute;
			bottom: -60px;
			left: 30px;
			border-radius: 50%;
			border: 5px solid white;
			width: 120px;
			height: 120px;
			overflow: hidden;
			background: #fff;
			box-shadow: 0 0 10px rgb(0 0 0 / 0.15);
		}

		.profile-image {
			width: 120px;
			height: 120px;
			object-fit: cover;
			cursor: pointer;
			transition: transform 0.3s ease;
		}

		.profile-image:hover {
			transform: scale(1.05);
		}

		.upload-btn {
			position: absolute;
			bottom: 0;
			right: 0;
			background-color: #0a66c2;
			color: white;
			border-radius: 50%;
			width: 32px;
			height: 32px;
			display: flex;
			justify-content: center;
			align-items: center;
			font-size: 18px;
			cursor: pointer;
			box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
			transition: background-color 0.3s ease;
		}

		.upload-btn:hover {
			background-color: #004182;
		}

		.profile-header {
			padding: 80px 30px 20px 180px;
		}

		.profile-header h1 {
			font-weight: 700;
			font-size: 1.8rem;
			margin-bottom: 5px;
		}

		.profile-header small {
			color: #666;
		}

		.badge-role {
			background-color: #e1ecf4;
			color: #0a66c2;
			font-weight: 600;
			border-radius: 0.5rem;
			padding: 4px 12px;
			margin-top: 8px;
			display: inline-block;
			font-size: 0.9rem;
		}

		.profile-actions {
			margin-top: 20px;
		}

		.profile-actions .btn {
			margin-right: 8px;
			font-weight: 600;
			border-radius: 0.3rem;
			padding: 8px 16px;
			font-size: 0.9rem;
		}

		.open-to-work {
			background: #eef3f8;
			border-radius: 0.5rem;
			padding: 15px 20px;
			margin-top: 30px;
			font-size: 1rem;
			color: #0a66c2;
			font-weight: 600;
		}

		.sidebar-card {
			border-radius: 0.5rem;
			box-shadow: 0 2px 6px rgb(32 33 36 / 0.28);
			background: white;
			padding: 20px;
			margin-bottom: 20px;
		}

		.sidebar-card h6 {
			font-weight: 700;
			font-size: 1.1rem;
			margin-bottom: 15px;
		}

		.sidebar-card p,
		.sidebar-card a {
			font-size: 0.9rem;
		}

		.sidebar-profile-link {
			color: #0a66c2;
			text-decoration: none;
		}

		.sidebar-profile-link:hover {
			text-decoration: underline;
		}

		.viewers-list {
			margin-top: 10px;
		}

		.viewers-list p {
			margin-bottom: 10px;
		}

		.viewers-list .btn {
			font-size: 0.85rem;
		}

		/* Responsive */
		@media (max-width: 767px) {
			.profile-header {
				padding-left: 20px;
				padding-top: 100px;
			}

			.profile-image-container {
				position: relative;
				bottom: 0;
				left: 50%;
				transform: translateX(-50%);
				margin-bottom: 15px;
			}
		}
	</style>
</head>

<body id="me-page">
	<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
		<div class="container-fluid">
			<a class="navbar-brand" href="home.jsp">JobFinder</a>
			<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
				data-bs-target="#navbarContent" aria-controls="navbarContent" aria-expanded="false"
				aria-label="Toggle navigation">
				<span class="navbar-toggler-icon"></span>
			</button>

			<div class="collapse navbar-collapse" id="navbarContent">
				<form class="d-flex me-auto ms-3" role="search" style="max-width: 350px;">
					<input class="form-control me-2" type="search" placeholder="Search"
						aria-label="Search" />
				</form>
				<ul class="navbar-nav mb-2 mb-lg-0 align-items-center">
					<li class="nav-item mx-2"><a class="nav-link" href="home.jsp"><i
							class="bi bi-house-door-fill"></i> Home</a></li>
					<li class="nav-item mx-2"><a class="nav-link" href="network.jsp"><i
							class="bi bi-people-fill"></i> Network</a></li>
					<li class="nav-item mx-2"><a class="nav-link" href="jobs.jsp"><i
							class="bi bi-briefcase-fill"></i> Jobs</a></li>
					<li class="nav-item mx-2"><a class="nav-link" href="messages.jsp"><i
							class="bi bi-chat-dots-fill"></i> Messages</a></li>
					<li class="nav-item mx-2"><a class="nav-link active" href="notifications.jsp"><i
							class="bi bi-bell-fill"></i> Notifications</a></li>
				</ul>

				<ul class="navbar-nav d-flex align-items-center ms-3">
					<li class="nav-item text-center mx-2">
						<a class="nav-link" href="me.jsp">
							<img src="aishwarya.jpg" alt="Me" class="rounded-circle" style="width: 32px; height: 32px;" />
						</a>
					</li>
				</ul>
			</div>
		</div>
	</nav>

	<div class="container mt-4">
		<div class="row">
			<div class="col-lg-8">
				<!-- Cover and Profile Image -->
				<div class="cover-container">
					<img src="cover-photo.jpg" alt="Cover Photo" class="profile-cover" />
					<div class="profile-image-container position-relative" tabindex="0" aria-label="Change profile photo">
						<img id="profileImage" src="aishwarya.jpg" alt="Profile Image" class="profile-image rounded-circle" />
						<label for="uploadPhoto" class="upload-btn" title="Change profile photo">
							<i class="bi bi-camera-fill"></i>
						</label>
						<input type="file" id="uploadPhoto" style="display:none" accept="image/*" onchange="previewImage(event)" />
					</div>
				</div>

				<!-- Profile Header -->
				<div class="profile-header">
					<h1>Aishwarya Kawade <small class="text-muted">(She/Her)</small></h1>
					<div class="badge-role">Full Stack Developer</div>
					<div class="mt-2 text-muted">
						<i class="bi bi-geo-alt-fill"></i> Pune, Maharashtra, India &nbsp;&nbsp;&nbsp;
						<i class="bi bi-envelope-fill"></i> <a href="mailto:aishwarya@example.com">aishwarya@example.com</a> &nbsp;&nbsp;&nbsp;
						<i class="bi bi-link-45deg"></i> <a href="https://linkedin.com/in/aishwarya-kawade" target="_blank" rel="noopener noreferrer">linkedin.com/in/aishwarya-kawade</a>
					</div>
					<div class="mt-1 text-muted">6 connections</div>

					<div class="profile-actions mt-3">
						<button class="btn btn-primary btn-sm" type="button"><i class="bi bi-pencil-fill me-1"></i> Edit Profile</button>
						<button class="btn btn-outline-secondary btn-sm" type="button"><i class="bi bi-plus-lg me-1"></i> Add Section</button>
						<button class="btn btn-outline-info btn-sm" type="button"><i class="bi bi-lightbulb-fill me-1"></i> Resources</button>
					</div>

					<div class="open-to-work mt-4">
						Open to work: <strong>Python Developer</strong>, <strong>Frontend Web Developer</strong> roles&nbsp;&nbsp;&nbsp;|&nbsp;&nbsp;&nbsp;<a href="#">Show details</a>
					</div>
				</div>

				<!-- Suggested For You -->
				<div class="card mt-4 shadow-sm">
					<div class="card-body">
						<h5 class="card-title">Suggested for you</h5>
						<p class="text-muted">Based on your profile and activity</p>

						<ul class="list-group list-group-flush">
							<li class="list-group-item d-flex justify-content-between align-items-center">
								<div>
									<img src="user1.jpg" alt="Suggested User" class="rounded-circle me-3" style="width:40px; height:40px; object-fit:cover;" />
									<strong>Rohit Sharma</strong><br />
									<small class="text-muted">Software Engineer at ABC Corp</small>
								</div>
								<button class="btn btn-sm btn-outline-primary">Connect</button>
							</li>
							<li class="list-group-item d-flex justify-content-between align-items-center">
								<div>
									<img src="user2.jpg" alt="Suggested User" class="rounded-circle me-3" style="width:40px; height:40px; object-fit:cover;" />
									<strong>Neha Patel</strong><br />
									<small class="text-muted">Frontend Developer at XYZ Ltd</small>
								</div>
								<button class="btn btn-sm btn-outline-primary">Connect</button>
							</li>
						</ul>
					</div>
				</div>
			</div>

			<div class="col-lg-4">
				<div class="sidebar-card shadow-sm">
					<h6>Profile language</h6>
					<p>English <a href="#" class="sidebar-profile-link">✎ Edit</a></p>
					<h6 class="mt-4">Public profile & URL</h6>
					<p>
						<a href="https://linkedin.com/in/aishwarya-kawade" target="_blank" class="sidebar-profile-link">
							www.linkedin.com/in/aishwarya-kawade
						</a> <a href="#" class="sidebar-profile-link">✎ Edit</a>
					</p>
				</div>

				<div class="sidebar-card shadow-sm text-center">
					<p><strong>Aishwarya, unlock your full potential with Premium</strong></p>
					<button class="btn btn-primary btn-sm w-100">Try for free!</button>
				</div>

				<div class="sidebar-card shadow-sm">
					<h6>People also viewed</h6>
					<div class="viewers-list">
						<div class="d-flex justify-content-between align-items-center mb-2">
							<div>
								<strong>Namrata Jadhav</strong><br />
								<small>Software Engineer</small>
							</div>
							<button class="btn btn-sm btn-outline-primary">Connect</button>
						</div>
						<div class="d-flex justify-content-between align-items-center">
							<div>
								<strong>Rajat Singh</strong><br />
								<small>Backend Developer</small>
							</div>
							<button class="btn btn-sm btn-outline-primary">Connect</button>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
	<script>
		function previewImage(event) {
			const file = event.target.files[0];
			if (file) {
				const reader = new FileReader();
				reader.onload = function (e) {
					document.getElementById('profileImage').src = e.target.result;
				};
				reader.readAsDataURL(file);
			}
		}
	</script>
</body>

</html>
