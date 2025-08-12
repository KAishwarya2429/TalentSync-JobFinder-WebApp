<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<title>Settings - JobFinder</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

<style type="text/css">
/* LinkedIn style for primary buttons */
.btn-primary {
	background-color: #0a66c2;
	border-color: #0a66c2;
	color: white;
	font-weight: 600;
	transition: background-color 0.3s ease, border-color 0.3s ease;
}

.btn-primary:hover, .btn-primary:focus, .btn-primary:active,
	.btn-primary.active {
	background-color: #004182;
	border-color: #004182;
	color: white;
}

/* LinkedIn style for outline buttons */
.btn-outline-primary {
	color: #0a66c2;
	border-color: #0a66c2;
	font-weight: 600;
	transition: background-color 0.3s ease, color 0.3s ease;
}

.btn-outline-primary:hover, .btn-outline-primary:focus,
	.btn-outline-primary:active, .btn-outline-primary.active {
	background-color: #0a66c2;
	border-color: #0a66c2;
	color: white;
}

/* Additional styling for layout */
body {
	background-color: #f3f2ef;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.settings-container {
	max-width: 700px;
	margin: 30px auto 50px;
	background: white;
	padding: 30px 40px;
	border-radius: 8px;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
}

.form-section {
	margin-bottom: 30px;
}

.section-title {
	font-weight: 600;
	color: #333;
	margin-bottom: 15px;
	border-bottom: 2px solid #0a66c2;
	padding-bottom: 5px;
}

#profile-img {
	width: 100px;
	height: 100px;
	border-radius: 50%;
	object-fit: cover;
	border: 2px solid #0a66c2;
}

/* Override Bootstrap form-control border color to fit theme */
.form-control {
	border-radius: 4px;
	border: 1.5px solid #ccc;
	transition: border-color 0.3s ease;
}

.form-control:focus {
	border-color: #0a66c2;
	box-shadow: 0 0 5px rgba(10, 102, 194, 0.5);
}

.form-check-label {
	user-select: none;
}
</style>
</head>
<body>

	<div class="settings-container">
		<h2 class="text-center mb-4">Account Settings</h2>

		<div class="form-section">
			<h5 class="section-title">Profile Picture</h5>
			<div class="d-flex align-items-center">
				<img id="profile-img" src="default-profile.png"
					alt="Profile Picture">
				<div class="ml-3">
					<input type="file" id="profile-upload" accept="image/*"
						onchange="previewImage()" class="form-control-file d-none">
					<button class="btn btn-secondary btn-sm"
						onclick="triggerFileInput()">Change Photo</button>
				</div>
			</div>
		</div>

		<div class="form-section">
			<h5 class="section-title">Account Preferences</h5>
			<div class="form-group">
				<label for="fullName">Full Name</label> <input type="text"
					class="form-control" id="fullName" value="Aishwarya">
			</div>
			<div class="form-group">
				<label for="headline">Professional Headline</label> <input
					type="text" class="form-control" id="headline"
					value="Software Engineer at JobFinder">
			</div>
			<div class="form-group">
				<label for="location">Location</label> <input type="text"
					class="form-control" id="location" value="Mumbai, India">
			</div>
			<div class="form-group">
				<label for="language">Language</label> <select class="form-control"
					id="language">
					<option selected>English</option>
					<option>Hindi</option>
					<option>Marathi</option>
				</select>
			</div>
		</div>

		<div class="form-section">
			<h5 class="section-title">Sign-In & Security</h5>
			<div class="form-group">
				<label for="email">Email Address</label> <input type="email"
					class="form-control" id="email" value="aishwarya@example.com">
			</div>
			<div class="form-group">
				<label for="currentPassword">Current Password</label> <input
					type="password" class="form-control" id="currentPassword">
			</div>
			<div class="form-group">
				<label for="newPassword">New Password</label> <input type="password"
					class="form-control" id="newPassword">
			</div>
			<div class="form-group">
				<label for="confirmPassword">Confirm New Password</label> <input
					type="password" class="form-control" id="confirmPassword">
			</div>
		</div>

		<div class="form-section">
			<h5 class="section-title">Visibility</h5>
			<div class="form-check">
				<input class="form-check-input" type="checkbox"
					id="profileVisibility" checked> <label
					class="form-check-label" for="profileVisibility"> Show my
					profile to search engines </label>
			</div>
			<div class="form-check">
				<input class="form-check-input" type="checkbox"
					id="activityVisibility"> <label class="form-check-label"
					for="activityVisibility"> Share my activity with my network
				</label>
			</div>
		</div>

		<div class="form-section">
			<h5 class="section-title">Data Privacy</h5>
			<div class="form-check">
				<input class="form-check-input" type="checkbox" id="dataUsage"
					checked> <label class="form-check-label" for="dataUsage">
					Allow JobFinder to use my data to improve services </label>
			</div>
			<div class="form-group mt-3">
				<button class="btn btn-outline-primary btn-sm">Download My
					Data</button>
			</div>
		</div>

		<div class="form-section">
			<h5 class="section-title">Notifications</h5>
			<div class="form-check">
				<input class="form-check-input" type="checkbox" id="jobAlerts"
					checked> <label class="form-check-label" for="jobAlerts">
					Email me about new job recommendations </label>
			</div>
			<div class="form-check">
				<input class="form-check-input" type="checkbox" id="profileViews">
				<label class="form-check-label" for="profileViews"> Notify
					me about profile views </label>
			</div>
			<div class="form-check">
				<input class="form-check-input" type="checkbox" id="messages"
					checked> <label class="form-check-label" for="messages">
					Send me messages from recruiters </label>
			</div>
		</div>

		<div class="text-center">
			<button class="btn btn-primary">Save Changes</button>
		</div>
	</div>

	<script>
		function previewImage() {
			const file = document.getElementById('profile-upload').files[0];
			const reader = new FileReader();

			reader.onload = function(e) {
				document.getElementById('profile-img').src = e.target.result;
			};

			if (file) {
				reader.readAsDataURL(file);
			}
		}

		function triggerFileInput() {
			document.getElementById('profile-upload').click();
		}
	</script>

	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
