<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Notifications | MyApp</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<link href="css/style.css" rel="stylesheet">
</head>
<body id="notifications">
	<nav
		class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
		<div class="container-fluid">
			<a class="navbar-brand fw-bold text-primary" href="home.jsp">JobFinder</a>

			<form class="d-flex me-auto" role="search" style="width: 300px;">
				<input class="form-control me-2" type="search" placeholder="Search"
					aria-label="Search">
			</form>

			<ul class="navbar-nav mb-2 mb-lg-0 d-flex align-items-center">
				<li class="nav-item text-center mx-2"><a class="nav-link"
					href="home.jsp"> <i class="bi bi-house-door-fill"></i><br>Home
				</a></li>
				<li class="nav-item text-center mx-2"><a class="nav-link"
					href="network.jsp"> <i class="bi bi-people-fill"></i><br>My
						Network
				</a></li>
				<li class="nav-item text-center mx-2"><a class="nav-link"
					href="jobs.jsp"> <i class="bi bi-briefcase-fill"></i><br>Jobs
				</a></li>
				<li class="nav-item text-center mx-2"><a class="nav-link"
					href="messaging.jsp"> <i class="bi bi-chat-dots-fill"></i><br>Messaging
				</a></li>
				<li class="nav-item text-center mx-2"><a class="nav-link"
					href="notifications.jsp"> <i class="bi bi-bell-fill"></i><br>Notifications
				</a></li>
				<li class="nav-item text-center mx-2"><a class="nav-link"
					href="me.jsp"> <img src="aishwarya.jpg" alt="Me"
						class="rounded-circle" style="width: 24px; height: 24px;"><br>Me
				</a></li>
			</ul>
		</div>
	</nav>
	<div class="container-fluid mt-3">
		<div class="row">

			<div class="col-md-3 sidebar">
				<h5>
					<img src="user-profile.jpg" alt="Profile" width="50"
						class="rounded-circle"> Aishwarya Kawade
				</h5>
				<p>
					Full stack developer<br>
					<small>Pune, Maharashtra</small>
				</p>
				<hr>
				<a href="#">View settings</a>
			</div>

			<div class="col-md-6">
				<h3 class="mt-4 mb-3">Notifications</h3>

				<div class="notification-card">
					<strong>Work From Home | Fresher Jobs & Internship</strong>
					<p>Google Job Opening 2025 Salary: Rs. 09-16 LPA 110+ Openings
						for Freshers...</p>
					<small class="text-muted">1h ago</small>
				</div>

				<div class="notification-card">
					<strong>Ramneet Kaur mentioned you in a comment</strong>
					<p>
						<b>Aishwarya Kawade:</b> Work from home Opportunity 🏡 💼 Multiple
						Position...
					</p>
					<small class="text-muted">2h ago</small>
				</div>

				<div class="notification-card">
					<strong>Ramneet Kaur liked your comment</strong>
					<p>"I'm interested" - 450+ Companies Hiring PAN India...</p>
					<small class="text-muted">2h ago</small>
				</div>
			</div>

			<div class="col-md-3">
				<div class="p-3 bg-white mt-4 rounded">
					<p>See who’s viewed your profile in the last 365 days</p>
					<a class="btn btn-primary btn-sm" href="#">Try for free!</a>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
