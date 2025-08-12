<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Admin Settings - JobFinder</title>
<!-- Roboto font -->
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap"
	rel="stylesheet" />
<style>
/* Reset and base */
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: 'Roboto', sans-serif;
	background-color: #f4f6f8;
	color: #333;
}
/* Navbar */
nav {
	background-color: #0077b5; /* LinkedIn blue */
	color: white;
	display: flex;
	align-items: center;
	padding: 0 20px;
	height: 60px;
	font-weight: 700;
	font-size: 1.2rem;
}

nav .logo {
	flex-grow: 1;
}

nav ul {
	list-style: none;
	margin: 0;
	padding: 0;
	display: flex;
	gap: 25px;
}

nav ul li {
	cursor: pointer;
}

nav ul li a {
	color: white;
	text-decoration: none;
	transition: color 0.3s ease;
}

nav ul li a:hover, nav ul li a.active {
	color: #f2f2f2;
	border-bottom: 2px solid white;
	padding-bottom: 4px;
}

/* Layout */
.container {
	display: flex;
	height: calc(100vh - 60px);
}
/* Sidebar */
.sidebar {
	background-color: white;
	width: 250px;
	box-shadow: 2px 0 5px rgba(0, 0, 0, 0.1);
	padding: 30px 20px;
}

.sidebar h2 {
	margin-top: 0;
	font-weight: 700;
	margin-bottom: 30px;
	color: #0077b5;
}

.sidebar ul {
	list-style: none;
	padding-left: 0;
}

.sidebar ul li {
	margin-bottom: 20px;
}

.sidebar ul li a {
	color: #0077b5;
	text-decoration: none;
	font-weight: 600;
	font-size: 1rem;
	display: block;
	padding: 8px 12px;
	border-radius: 5px;
	transition: background-color 0.3s ease;
}

.sidebar ul li a:hover, .sidebar ul li a.active {
	background-color: #0077b5;
	color: white;
}

/* Main Content */
.main-content {
	flex-grow: 1;
	background-color: white;
	padding: 40px 50px;
	overflow-y: auto;
}

.main-content h1 {
	margin-top: 0;
	font-weight: 700;
	color: #0077b5;
	margin-bottom: 25px;
}

form {
	max-width: 600px;
}

label {
	display: block;
	margin-bottom: 8px;
	font-weight: 600;
}

input[type="text"], input[type="email"], input[type="password"], select
	{
	width: 100%;
	padding: 10px 12px;
	margin-bottom: 20px;
	border: 1.8px solid #ccc;
	border-radius: 6px;
	font-size: 1rem;
	transition: border-color 0.3s ease;
}

input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus,
	select:focus {
	outline: none;
	border-color: #0077b5;
}

button {
	background-color: #0077b5;
	color: white;
	border: none;
	padding: 12px 25px;
	font-size: 1rem;
	border-radius: 6px;
	cursor: pointer;
	font-weight: 700;
	transition: background-color 0.3s ease;
}

button:hover {
	background-color: #005f8d;
}

/* Responsive */
@media ( max-width : 768px) {
	.container {
		flex-direction: column;
	}
	.sidebar {
		width: 100%;
		box-shadow: none;
		padding: 20px 15px;
		display: flex;
		overflow-x: auto;
	}
	.sidebar ul {
		display: flex;
		gap: 20px;
	}
	.sidebar ul li {
		margin-bottom: 0;
	}
	.main-content {
		padding: 30px 20px;
	}
}
</style>
</head>
<body>

	<nav>
		<div class="logo">JobFinder Admin Panel</div>
		<ul>
			<li><a href="Admin_dashboard.jsp">Dashboard</a></li>
			<li><a href="Setting.jsp" class="active">Settings</a></li>
			<li><a href="Manage_Jobs.jsp">Manage Jobs</a></li>
			<li><a href="Logout.jsp">Logout</a></li>
		</ul>
	</nav>

	<div class="container">
		<aside class="sidebar">
			<h2>Settings</h2>
			<ul>
				<li><a href="#profile" class="active">Profile Info</a></li>
				<li><a href="#password">Change Password</a></li>
				<li><a href="#notifications">Notifications</a></li>
				<li><a href="#social">Social Media</a></li>
			</ul>
		</aside>

		<section class="main-content">
			<h1>Settings</h1>

			<form action="SettingsController" method="POST">
				<!-- Profile Info Section -->
				<div id="profile">
					<h3>Profile Information</h3>
					<label for="adminName">Admin Name</label> <input type="text"
						id="adminName" name="adminName" value="Admin Name" required>

					<label for="adminEmail">Email</label> <input type="email"
						id="adminEmail" name="adminEmail" value="admin@example.com"
						required>
				</div>

				<!-- Change Password Section -->
				<div id="password" style="margin-top: 40px;">
					<h3>Change Password</h3>
					<label for="currentPassword">Current Password</label> <input
						type="password" id="currentPassword" name="currentPassword"
						placeholder="Enter current password" required> <label
						for="newPassword">New Password</label> <input type="password"
						id="newPassword" name="newPassword"
						placeholder="Enter new password" required> <label
						for="confirmPassword">Confirm New Password</label> <input
						type="password" id="confirmPassword" name="confirmPassword"
						placeholder="Confirm new password" required>
				</div>

				<!-- Notifications Section -->
				<div id="notifications" style="margin-top: 40px;">
					<h3>Notification Preferences</h3>
					<label for="emailNotifications">Email Notifications</label> <select
						id="emailNotifications" name="emailNotifications" required>
						<option value="enabled" selected>Enabled</option>
						<option value="disabled">Disabled</option>
					</select>
				</div>

				<!-- Social Media Section -->
				<div id="social" style="margin-top: 40px;">
					<h3>Social Media Profiles</h3>

					<label for="linkedin">LinkedIn Profile URL</label> <input
						type="text" id="linkedin" name="linkedin"
						placeholder="https://www.linkedin.com/in/your-profile"
						value="https://www.linkedin.com/in/admin"> <label
						for="twitter">Twitter Profile URL</label> <input type="text"
						id="twitter" name="twitter"
						placeholder="https://twitter.com/your-handle" value=""> <label
						for="github">GitHub Profile URL</label> <input type="text"
						id="github" name="github"
						placeholder="https://github.com/your-username" value="">
				</div>

				<button type="submit">Save Changes</button>
			</form>
		</section>
	</div>

	<script>
    // Sidebar anchor navigation highlight
    const sidebarLinks = document.querySelectorAll('.sidebar ul li a');
    sidebarLinks.forEach(link => {
        link.addEventListener('click', e => {
            sidebarLinks.forEach(l => l.classList.remove('active'));
            e.target.classList.add('active');
        });
    });
</script>

</body>
</html>
