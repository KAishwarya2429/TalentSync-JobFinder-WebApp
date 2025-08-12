<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Network | TalentSync</title>

<!-- Bootstrap & Icons -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />

<style>
body {
	background-color: #f4f4f4;
}

.mynetwork-profile-img {
	width: 50px;
	height: 50px;
	border-radius: 50%;
	object-fit: cover;
}

.mynetwork-sidebar-card, .mynetwork-connection-card, .mynetwork-suggestion-card {
	background: #fff;
	padding: 15px;
	border-radius: 10px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.05);
	margin-bottom: 20px;
	transition: 0.3s;
}

.mynetwork-sidebar-card:hover, .mynetwork-connection-card:hover, .mynetwork-suggestion-card:hover {
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
}

.btn-sm {
	font-size: 0.75rem;
}

.navbar-brand {
	font-weight: bold;
	color: #0A66C2;
}

.navbar-brand:hover {
	color: #004182;
}

.navbar-nav .nav-link {
	color: #444;
}

.navbar-nav .nav-link:hover {
	color: #0A66C2;
}

.navbar-nav img {
	width: 30px;
	height: 30px;
	border-radius: 50%;
	object-fit: cover;
}
</style>
</head>

<body id="mynetwork">

<!-- New Navbar Start -->
<nav class="navbar navbar-expand-lg sticky-top" style="background-color: #fff; box-shadow: 0 2px 4px rgb(0 0 0 / 0.1);">
  <div class="container-fluid">
    <a class="navbar-brand d-flex align-items-center" href="#">TalentSync</a>
    <form class="d-none d-md-flex flex-grow-1 mx-4" role="search" style="max-width: 600px;">
      <div class="input-group w-100">
        <span class="input-group-text bg-white border border-end-0" id="search-icon" style="color: #0A66C2;">
          <i class="bi bi-search" style="font-size: 1.2rem;"></i>
        </span>
        <input
          type="search"
          class="form-control border-start-0"
          placeholder="Search for jobs, people..."
          aria-label="Search"
          aria-describedby="search-icon"
          style="border-radius: 20px; height: 40px; font-size: 0.9rem;"
        />
      </div>
    </form>
    <ul class="navbar-nav ms-auto d-flex align-items-center gap-4" style="font-size: 0.9rem; font-weight: 600;">
      <li class="nav-item text-center">
        <a class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary" href="Home.jsp">
          <i class="bi bi-house-door-fill"></i><span>Home</span>
        </a>
      </li>
      <li class="nav-item text-center">
        <a class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary" href="Mynetwork.jsp">
          <i class="bi bi-people-fill"></i><span>My Network</span>
        </a>
      </li>
      <li class="nav-item text-center">
        <a class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary" href="MyJobs.jsp">
          <i class="bi bi-briefcase-fill"></i><span>Jobs</span>
        </a>
      </li>
      <li class="nav-item text-center">
        <a class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary" href="Messaging.jsp">
          <i class="bi bi-chat-dots-fill"></i><span>Messaging</span>
        </a>
      </li>
      <li class="nav-item text-center">
        <a class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary" href="Notifications.jsp">
          <i class="bi bi-bell-fill"></i><span>Notifications</span>
        </a>
      </li>
      <li class="nav-item dropdown text-center">
        <a class="nav-link dropdown-toggle d-flex flex-column align-items-center" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
          <img src="uploads/aishuprofile1.jpg" alt="Me" />
          <span>Me</span>
        </a>
        <ul class="dropdown-menu dropdown-menu-end text-center">
          <li><a class="dropdown-item" href="Profile.jsp">View Profile</a></li>
          <li><a class="dropdown-item" href="setting.jsp">Settings</a></li>
          <li><hr class="dropdown-divider" /></li>
          <li><a class="dropdown-item text-danger" href="Logout.jsp">Logout</a></li>
        </ul>
      </li>
    </ul>
  </div>
</nav>
<!-- New Navbar End -->

<!-- Main Content -->
<div class="container-fluid mt-4">
	<div class="row">
		<!-- Sidebar -->
		<div class="col-md-3">
			<div class="mynetwork-sidebar-card text-center">
				<i class="bi bi-person-circle" style="font-size: 4rem;"></i>
				<h6 class="mt-2">Aishwarya Kawade</h6>
				<p class="text-muted small">Full Stack Developer</p>
				<button class="btn btn-outline-primary btn-sm">View Profile</button>
			</div>
			<div class="mynetwork-sidebar-card">
				<h6 class="mb-3">Manage My Network</h6>
				<ul class="list-unstyled">
					<li><a href="#" class="text-decoration-none">Connections <span class="badge bg-primary">6</span></a></li>
					<li><a href="#" class="text-decoration-none">Contacts</a></li>
					<li><a href="#" class="text-decoration-none">Groups</a></li>
					<li><a href="#" class="text-decoration-none">Events</a></li>
					<li><a href="#" class="text-decoration-none">Hashtags</a></li>
				</ul>
			</div>
		</div>

		<!-- Main Content Column -->
		<div class="col-md-6">
			<!-- Invitations -->
			<div class="mynetwork-connection-card animate__animated animate__fadeIn">
				<h6>Invitations</h6>
				<div class="d-flex align-items-center justify-content-between mt-2">
					<div class="d-flex align-items-center">
						<i class="bi bi-person-circle me-3" style="font-size: 2rem;"></i>
						<div>
							<strong>Rohan Mehta</strong><br>
							<small class="text-muted">Backend Developer at Infosys</small>
						</div>
					</div>
					<div>
						<button class="btn btn-outline-primary btn-sm">Accept</button>
						<button class="btn btn-outline-secondary btn-sm">Ignore</button>
					</div>
				</div>
			</div>

			<!-- Suggestions -->
			<div class="mynetwork-suggestion-card animate__animated animate__fadeIn">
				<h6>People you may know</h6>
				<div class="row">
					<div class="col-md-6 mb-3">
						<div class="d-flex align-items-center">
							<i class="bi bi-person-circle me-3" style="font-size: 2rem;"></i>
							<div>
								<strong>Neha Kulkarni</strong><br>
								<small>Software Engineer at Wipro</small>
							</div>
						</div>
						<button class="btn btn-primary btn-sm w-100 mt-2">Connect</button>
					</div>
					<div class="col-md-6 mb-3">
						<div class="d-flex align-items-center">
							<i class="bi bi-person-circle me-3" style="font-size: 2rem;"></i>
							<div>
								<strong>Amit Singh</strong><br>
								<small>Cloud Engineer at AWS</small>
							</div>
						</div>
						<button class="btn btn-primary btn-sm w-100 mt-2">Connect</button>
					</div>
				</div>
				<a href="#" class="text-primary">See all suggestions</a>
			</div>
		</div>

		<!-- Right Sidebar -->
		<div class="col-md-3">
			<div class="mynetwork-sidebar-card animate__animated animate__fadeIn">
				<h6>Groups You May Like</h6>
				<ul class="list-unstyled small">
					<li><strong>Full Stack Developers India</strong><br><span class="text-muted">8.4k members</span></li>
					<li><strong>Women in Tech Pune</strong><br><span class="text-muted">3.2k members</span></li>
					<li><strong>AI Enthusiasts</strong><br><span class="text-muted">12k members</span></li>
				</ul>
				<a href="#" class="text-primary">Join more groups</a>
			</div>
		</div>
	</div>
</div>

<!-- JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
