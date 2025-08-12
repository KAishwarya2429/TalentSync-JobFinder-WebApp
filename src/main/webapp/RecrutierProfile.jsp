<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Create Your Recruiter Profile</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0" />
<style>
@import
	url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap')
	;

body {
	font-family: 'Montserrat', sans-serif;
	background-color: #f3f6f8;
	margin: 0;
	padding: 0;
}

.profile-body {
	max-width: 720px;
	margin: 50px auto;
	background: #fff;
	padding: 40px 50px;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
}

.profile-header-title {
	text-align: center;
	margin-bottom: 35px;
	color: #0073b1; /* LinkedIn Blue */
	font-weight: 700;
	font-size: 2rem;
	letter-spacing: 1px;
}

.profile-upload-container {
	text-align: center;
	margin-bottom: 30px;
}

.upload-circle-container {
	display: inline-block;
	position: relative;
}

.upload-circle {
	width: 130px;
	height: 130px;
	border-radius: 50%;
	background-color: #e1e9ee;
	overflow: hidden;
	cursor: pointer;
	position: relative;
	display: inline-block;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	transition: background-color 0.3s ease;
}

.upload-circle:hover {
	background-color: #d0dce4;
}

.upload-circle img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.upload-circle input[type="file"] {
	display: none;
}

.plus-button {
	position: absolute;
	bottom: 5px;
	right: 5px;
	background-color: #0073b1;
	color: #fff;
	border-radius: 50%;
	width: 28px;
	height: 28px;
	line-height: 28px;
	text-align: center;
	font-size: 20px;
	font-weight: 700;
	border: 2px solid #fff;
	box-shadow: 0 0 5px rgba(0, 115, 177, 0.6);
	user-select: none;
}

.form-container {
	display: flex;
	flex-direction: column;
}

.form-container label {
	margin-top: 15px;
	margin-bottom: 6px;
	font-weight: 600;
	color: #444;
}

.form-container input[type="text"], .form-container input[type="email"],
	.form-container input[type="tel"], .form-container textarea {
	padding: 12px 14px;
	border: 1px solid #cfd8dc;
	border-radius: 6px;
	width: 100%;
	box-sizing: border-box;
	font-size: 1rem;
	transition: border-color 0.3s ease;
}

.form-container input[type="text"]:focus, .form-container input[type="email"]:focus,
	.form-container input[type="tel"]:focus, .form-container textarea:focus
	{
	border-color: #0073b1;
	outline: none;
	box-shadow: 0 0 5px rgba(0, 115, 177, 0.4);
}

.form-container textarea {
	resize: vertical;
	min-height: 90px;
}

/* File inputs styled like buttons */
input[type="file"] {
	font-size: 1rem;
	margin-top: 6px;
}

.button-container {
	margin-top: 28px;
	display: flex;
	gap: 20px;
	justify-content: center;
	flex-wrap: wrap;
}

.button-container button, .submit-button {
	background-color: #0073b1;
	border: none;
	color: white;
	padding: 12px 22px;
	font-size: 1rem;
	font-weight: 600;
	border-radius: 6px;
	cursor: pointer;
	transition: background-color 0.3s ease;
	box-shadow: 0 2px 6px rgba(0, 115, 177, 0.4);
}

.button-container button:hover, .submit-button:hover {
	background-color: #005582;
	box-shadow: 0 4px 12px rgba(0, 88, 130, 0.6);
}

.message {
	color: #cc0000;
	text-align: center;
	margin-bottom: 20px;
	font-weight: 700;
	font-size: 1.1rem;
}
</style>
</head>
<body>
	<div class="profile-body" id="profile-body">
		<h2 class="profile-header-title">Create Your Recruiter Profile</h2>

		<!-- Display session message -->
		<c:if test="${not empty sessionScope.message}">
			<p class="message">${sessionScope.message}</p>
			<c:remove var="message" scope="session" />
		</c:if>

		<form class="form-container" 
      action="RecruiterController" 
      method="POST" 
      enctype="multipart/form-data" 
      onsubmit="return validateFileInput()">
		

			<!-- Profile picture upload -->
			<div class="profile-upload-container">
				<div class="upload-circle-container">
					<div class="upload-circle" onclick="triggerFileInput()"
						role="button" tabindex="0" aria-label="Upload profile picture">
						<img id="profile-img" src="images/default-profile.jpg"
							alt="Profile Picture" /> <input type="file" id="profile-upload"
							name="profilePicture" accept="image/jpeg, image/png" />
						<div class="plus-button">+</div>
					</div>
				</div>
			</div>

			<label for="firstName">First Name:</label> <input type="text"
				id="firstName" name="firstName" maxlength="50" required /> <label
				for="lastName">Last Name:</label> <input type="text" id="lastName"
				name="lastName" maxlength="50" required /> <label for="email">Email:</label>
			<input type="email" id="email" name="email" maxlength="100" required />

			<label for="phone">Phone Number:</label> <input type="tel" id="phone"
				name="phoneNumber" pattern="[0-9]{10}"
				title="Enter 10-digit phone number" required /> <label
				for="company">Company Name:</label> <input type="text" id="company"
				name="companyName" maxlength="100" required /> <label
				for="designation">Designation / Role:</label> <input type="text"
				id="designation" name="designation" maxlength="100" required /> <label
				for="address">Address:</label>
			<textarea id="address" name="address" rows="3" maxlength="300"
				required></textarea>

			<label for="description">Profile Description:</label>
			<textarea id="description" name="profileDescription" rows="5"
				maxlength="1000"
				placeholder="Brief about yourself or your recruiting team..."></textarea>

			<label for="linkedin">LinkedIn Profile URL:</label> <input
				type="text" id="linkedin" name="linkedinProfile" maxlength="200"
				placeholder="https://www.linkedin.com/in/username" /> <label
				for="resume">Upload Your Resume (PDF/DOCX):</label> <input
				type="file" id="resume" name="resume" accept=".pdf,.docx" />

			<div class="button-container">
				<button type="button"
					onclick="window.location.href='education_details.jsp';">Add
					Education</button>
				<button type="button"
					onclick="window.location.href='certificate.jsp';">Add
					Certificate</button>
			</div>

			<input type="hidden" name="userId" value="1" />
			 <input type="hidden" name="action" value="insert" />

			<button type="submit" class="submit-button">Save Profile</button>
		</form>
	</div>

	<script>
		function triggerFileInput() {
			document.getElementById('profile-upload').click();
		}

		function previewImage() {
			const input = document.getElementById('profile-upload');
			const img = document.getElementById('profile-img');
			if (input.files && input.files[0]) {
				const reader = new FileReader();
				reader.onload = function(e) {
					img.src = e.target.result;
				};
				reader.readAsDataURL(input.files[0]);
			}
		}

		document.getElementById('profile-upload').addEventListener('change',
				previewImage);

		function validateFileInput() {
			const image = document.getElementById('profile-upload').files[0];
			const resume = document.getElementById('resume').files[0];

			// Validate profile picture
			if (image) {
				const allowedImageTypes = [ 'image/jpeg', 'image/png' ];
				if (!allowedImageTypes.includes(image.type)) {
					alert('Only JPG and PNG images are allowed for profile picture.');
					return false;
				}
				if (image.size > 5 * 1024 * 1024) { // 5MB
					alert('Profile picture size must be less than 5MB.');
					return false;
				}
			}

			// Validate resume file
			if (resume) {
				const allowedResumeTypes = [ 'application/pdf',
						'application/vnd.openxmlformats-officedocument.wordprocessingml.document' ];
				if (!allowedResumeTypes.includes(resume.type)) {
					alert('Resume must be a PDF or DOCX file.');
					return false;
				}
				if (resume.size > 10 * 1024 * 1024) { // 10MB
					alert('Resume size must be less than 10MB.');
					return false;
				}
			}

			return true;
		}
	</script>
</body>
</html>
