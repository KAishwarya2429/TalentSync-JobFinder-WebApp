<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Settings | Professional Portal</title>
<style>
@import
	url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap')
	;

/* Reset */
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Inter', sans-serif;
	background: #fafafa;
	color: #262626;
	height: 100vh;
	display: flex;
	overflow: hidden;
}

/* Sidebar */
.sidebar {
	width: 260px;
	background: #fff;
	border-right: 1px solid #dbdbdb;
	display: flex;
	flex-direction: column;
	padding: 30px 20px;
}

.sidebar h2 {
	font-weight: 700;
	font-size: 1.5rem;
	color: #262626;
	margin-bottom: 40px;
	letter-spacing: 1px;
}

.nav-links {
	list-style: none;
	display: flex;
	flex-direction: column;
	gap: 20px;
}

.nav-links li {
	font-weight: 600;
	font-size: 1rem;
	color: #262626;
	cursor: pointer;
	padding: 12px 15px;
	border-radius: 8px;
	transition: background-color 0.25s ease;
	display: flex;
	align-items: center;
	gap: 12px;
}

.nav-links li:hover, .nav-links li.active {
	background: #efefef;
}

.nav-links li svg {
	width: 20px;
	height: 20px;
	fill: #999;
	transition: fill 0.25s ease;
}

.nav-links li:hover svg, .nav-links li.active svg {
	fill: #262626;
}

/* Main content */
.main-content {
	flex: 1;
	padding: 40px 60px;
	overflow-y: auto;
}

/* Section header */
h1 {
	font-weight: 700;
	font-size: 2rem;
	margin-bottom: 30px;
	color: #262626;
}

/* Form */
form {
	max-width: 600px;
}

label {
	font-weight: 600;
	display: block;
	margin-bottom: 6px;
	color: #444;
}

input[type="text"], input[type="email"], input[type="password"], select
	{
	width: 100%;
	padding: 12px 14px;
	font-size: 1rem;
	border: 1px solid #dbdbdb;
	border-radius: 8px;
	margin-bottom: 20px;
	transition: border-color 0.3s ease;
}

input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus,
	select:focus {
	outline: none;
	border-color: #3897f0;
	box-shadow: 0 0 5px rgba(56, 151, 240, 0.5);
}

/* Checkbox style */
.checkbox-group {
	display: flex;
	align-items: center;
	gap: 10px;
	margin-bottom: 25px;
}

.checkbox-group input[type="checkbox"] {
	width: 18px;
	height: 18px;
	cursor: pointer;
}

.checkbox-group label {
	font-weight: 500;
	color: #555;
}

/* Section divider */
.section-divider {
	margin: 40px 0;
	border-bottom: 1px solid #e6e6e6;
}

/* Button */
.btn-submit {
	background: #3897f0;
	border: none;
	padding: 14px 0;
	width: 100%;
	font-weight: 700;
	font-size: 1.1rem;
	color: white;
	border-radius: 8px;
	cursor: pointer;
	transition: background-color 0.3s ease;
}

.btn-submit:hover {
	background: #2a78c4;
}

/* Messages */
.message {
	padding: 15px 20px;
	border-radius: 8px;
	margin-bottom: 30px;
	font-weight: 600;
}

.message.success {
	background-color: #d7f5d7;
	color: #238823;
	border: 1.5px solid #7cc47c;
}

.message.error {
	background-color: #fcdede;
	color: #bb0000;
	border: 1.5px solid #e07a7a;
}

/* Responsive */
@media ( max-width : 900px) {
	body {
		flex-direction: column;
	}
	.sidebar {
		width: 100%;
		border-right: none;
		border-bottom: 1px solid #dbdbdb;
		flex-direction: row;
		overflow-x: auto;
		padding: 10px 20px;
		gap: 15px;
	}
	.sidebar h2 {
		display: none;
	}
	.nav-links {
		flex-direction: row;
		gap: 15px;
	}
	.nav-links li {
		padding: 8px 12px;
		font-size: 0.9rem;
		border-radius: 6px;
	}
	.main-content {
		padding: 30px 20px;
	}
}
</style>
</head>
<body>

	<aside class="sidebar">
		<h2>Settings</h2>
		<ul class="nav-links">
			<li class="active" onclick="showSection('profile')">
				<!-- Profile Icon --> <svg aria-hidden="true" focusable="false"
					viewBox="0 0 24 24">
					<path
						d="M12 12c2.21 0 4-1.79 4-4s-1.79-4-4-4-4 1.79-4 4 1.79 4 4 4zM12 14c-3.31 0-6 2.69-6 6v1h12v-1c0-3.31-2.69-6-6-6z" /></svg>
				Profile
			</li>
			<li onclick="showSection('notifications')">
				<!-- Bell Icon --> <svg aria-hidden="true" focusable="false"
					viewBox="0 0 24 24">
					<path
						d="M12 22c1.1 0 2-.89 2-2h-4a2 2 0 002 2zm6-6v-5c0-3.07-1.63-5.64-4.5-6.32V4a1.5 1.5 0 00-3 0v.68C7.63 5.36 6 7.92 6 11v5l-2 2v1h16v-1l-2-2z" /></svg>
				Notifications
			</li>
			<li onclick="showSection('password')">
				<!-- Lock Icon --> <svg aria-hidden="true" focusable="false"
					viewBox="0 0 24 24">
					<path
						d="M12 17a2 2 0 002-2v-3a2 2 0 00-4 0v3a2 2 0 002 2zm6-8h-1V7a5 5 0 00-10 0v2H6a2 2 0 00-2 2v7a2 2 0 002 2h12a2 2 0 002-2v-7a2 2 0 00-2-2z" /></svg>
				Password
			</li>
		</ul>
	</aside>

	<main class="main-content">

		<h1 id="section-title">Profile</h1>

		<c:if test="${not empty message}">
			<div class="message ${messageType}">${message}</div>
		</c:if>

		<form action="UpdateRecruiterSettingsServlet" method="post"
			autocomplete="off" id="settings-form">

			<!-- Profile Section -->
			<div id="profile-section">
				<label for="companyName">Company Name</label> <input type="text"
					id="companyName" name="companyName"
					value="${recruiter.companyName}" placeholder="Your company name"
					required maxlength="100" /> <label for="email">Email
					Address</label> <input type="email" id="email" name="email"
					value="${recruiter.email}" placeholder="Your professional email"
					required /> <label for="phone">Phone Number</label> <input
					type="text" id="phone" name="phone" value="${recruiter.phone}"
					placeholder="Optional: +1 234 567 890" pattern="[\d\s+()-]{7,20}"
					title="Phone number should contain only digits, spaces, plus, hyphens or parentheses." />
			</div>

			<!-- Notifications Section -->
			<div id="notifications-section" style="display: none;">
				<div class="checkbox-group">
					<input type="checkbox" id="emailNotify" name="emailNotify"
						${recruiter.emailNotify ? 'checked' : ''} /> <label
						for="emailNotify">Email Notifications</label>
				</div>
				<div class="checkbox-group">
					<input type="checkbox" id="smsNotify" name="smsNotify"
						${recruiter.smsNotify ? 'checked' : ''} /> <label
						for="smsNotify">SMS Notifications</label>
				</div>
			</div>

			<!-- Password Section -->
			<div id="password-section" style="display: none;">
				<label for="currentPassword">Current Password</label> <input
					type="password" id="currentPassword" name="currentPassword"
					placeholder="Enter current password" autocomplete="new-password" />

				<label for="newPassword">New Password</label> <input type="password"
					id="newPassword" name="newPassword"
					placeholder="Enter new password" autocomplete="new-password" />

				<label for="confirmPassword">Confirm New Password</label> <input
					type="password" id="confirmPassword" name="confirmPassword"
					placeholder="Re-enter new password" autocomplete="new-password" />
			</div>

			<button type="submit" class="btn-submit">Save Changes</button>
		</form>
	</main>

	<script>
    const sections = {
      profile: document.getElementById('profile-section'),
      notifications: document.getElementById('notifications-section'),
      password: document.getElementById('password-section'),
    };

    const navLinks = document.querySelectorAll('.nav-links li');
    const sectionTitle = document.getElementById('section-title');

    function showSection(section) {
      // Hide all sections
      Object.values(sections).forEach(sec => sec.style.display = 'none');
      // Show chosen section
      sections[section].style.display = 'block';

      // Update title
      if(section === 'profile') sectionTitle.textContent = 'Profile';
      else if(section === 'notifications') sectionTitle.textContent = 'Notifications';
      else if(section === 'password') sectionTitle.textContent = 'Password';

      // Update active nav item
      navLinks.forEach(li => li.classList.remove('active'));
      document.querySelector(`.nav-links li[onclick="showSection('${section}')"]`).classList.add('active');
    }

    // Initialize default
    showSection('profile');
  </script>

</body>
</html>
