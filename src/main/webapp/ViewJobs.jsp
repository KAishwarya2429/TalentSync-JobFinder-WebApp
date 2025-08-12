<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>View Jobs | Recruiter Dashboard</title>
<meta name="viewport" content="width=device-width, initial-scale=1" />

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<!-- Font Awesome -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<!-- Google Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap"
	rel="stylesheet" />

<style>
body {
	font-family: 'Inter', sans-serif;
	background-color: #f8f9fa;
}

.sidebar {
	height: 100vh;
	background-color: #0a66c2;
	color: white;
	padding: 2rem 1rem;
	position: fixed;
	width: 220px;
}

.sidebar h3 {
	font-weight: bold;
	font-size: 1.5rem;
	margin-bottom: 2rem;
}

.sidebar a {
	color: white;
	display: block;
	margin: 1rem 0;
	text-decoration: none;
	font-weight: 500;
}

.sidebar a:hover {
	text-decoration: underline;
}

.main {
	margin-left: 240px;
	padding: 2rem;
}

.job-card {
	background: #fff;
	border-radius: 15px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
	padding: 1.5rem;
	margin-bottom: 1.5rem;
	transition: all 0.3s ease-in-out;
}

.job-card:hover {
	transform: scale(1.01);
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
}

.job-title {
	font-weight: bold;
	font-size: 1.3rem;
	color: #0a66c2;
}

.job-info {
	font-size: 0.9rem;
	color: #555;
	margin-top: 0.3rem;
}

.status-badge {
	font-size: 0.85rem;
	padding: 5px 12px;
	border-radius: 50px;
	color: white;
}

.status-open {
	background-color: #198754;
}

.status-closed {
	background-color: #dc3545;
}

.animated-header {
	display: flex;
	align-items: center;
	gap: 1rem;
}

.animated-header img {
	width: 50px;
	height: 50px;
}

.action-btns .btn {
	margin-right: 0.5rem;
}

.search-bar {
	margin-bottom: 2rem;
}
</style>
</head>

<body>

	<!-- Sidebar -->
	<div class="sidebar">
		<h3>Recruiter</h3>
		<a href="recruiter_dashboard.jsp"><i class="fas fa-home"></i>
			Dashboard</a> <a href="ViewJobs.jsp"><i class="fas fa-briefcase"></i>
			View Jobs</a> <a href="PostJob.jsp"><i class="fas fa-plus-circle"></i>
			Post a Job</a> <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i>
			Logout</a>
	</div>

	<!-- Main Content -->
	<div class="main">
		<div class="animated-header mb-4">
			<img
				src="https://lottie.host/88c78a4e-33fa-4e6a-ae94-f5a7a80f3d8d/QdHG8d6bLW.json"
				alt="animation" />
			<h2 class="fw-bold">Jobs You Have Posted</h2>
		</div>

		<input type="text" class="form-control search-bar"
			placeholder="Search jobs by title or location...">

		<!-- Example Job Cards -->
		<div class="job-card">
			<div class="d-flex justify-content-between">
				<div>
					<div class="job-title">Frontend Developer</div>
					<div class="job-info">
						<i class="fas fa-map-marker-alt"></i> Mumbai, India
					</div>
					<div class="job-info">
						<i class="fas fa-calendar-alt"></i> Posted: 15 May 2025
					</div>
				</div>
				<span class="status-badge status-open align-self-start">Open</span>
			</div>
			<div class="mt-3 action-btns">
				<button class="btn btn-sm btn-outline-primary">View</button>
				<button class="btn btn-sm btn-outline-success">Edit</button>
				<button class="btn btn-sm btn-outline-danger">Delete</button>
			</div>
		</div>

		<div class="job-card">
			<div class="d-flex justify-content-between">
				<div>
					<div class="job-title">Java Backend Engineer</div>
					<div class="job-info">
						<i class="fas fa-map-marker-alt"></i> Remote
					</div>
					<div class="job-info">
						<i class="fas fa-calendar-alt"></i> Posted: 10 May 2025
					</div>
				</div>
				<span class="status-badge status-closed align-self-start">Closed</span>
			</div>
			<div class="mt-3 action-btns">
				<button class="btn btn-sm btn-outline-primary">View</button>
				<button class="btn btn-sm btn-outline-success">Edit</button>
				<button class="btn btn-sm btn-outline-danger">Delete</button>
			</div>
		</div>

	</div>

	<!-- Bootstrap & FontAwesome -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
