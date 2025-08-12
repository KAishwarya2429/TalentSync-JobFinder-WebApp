<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Create Your Profile</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<style>
@import url('https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600&display=swap');

:root {
	--linkedin-blue: #0a66c2;
	--linkedin-blue-dark: #004182;
	--linkedin-gray-light: #f3f6f8;
	--linkedin-gray-border: #cfd8dc;
	--linkedin-shadow: rgba(0, 115, 177, 0.4);
}

body {
	font-family: 'Montserrat', sans-serif;
	background-color: var(--linkedin-gray-light);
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
	color: var(--linkedin-blue);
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
	background-color: var(--linkedin-blue);
	color: #fff;
	border-radius: 50%;
	width: 28px;
	height: 28px;
	line-height: 28px;
	text-align: center;
	font-size: 20px;
	font-weight: 700;
	border: 2px solid #fff;
	box-shadow: 0 0 5px var(--linkedin-shadow);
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
	color: #333;
}

.form-container input[type="text"],
.form-container input[type="email"],
.form-container input[type="tel"],
.form-container textarea {
	padding: 12px 14px;
	border: 1px solid var(--linkedin-gray-border);
	border-radius: 6px;
	width: 100%;
	box-sizing: border-box;
	font-size: 1rem;
	transition: border-color 0.3s ease, box-shadow 0.3s ease;
}

.form-container input:focus,
.form-container textarea:focus {
	border-color: var(--linkedin-blue);
	outline: none;
	box-shadow: 0 0 5px var(--linkedin-shadow);
}

textarea {
	resize: vertical;
	min-height: 90px;
}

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

.button-container button,
.submit-button {
	background-color: var(--linkedin-blue);
	border: none;
	color: white;
	padding: 12px 22px;
	font-size: 1rem;
	font-weight: 600;
	border-radius: 6px;
	cursor: pointer;
	transition: background-color 0.3s ease, box-shadow 0.3s ease;
	box-shadow: 0 2px 6px var(--linkedin-shadow);
}

.button-container button:hover,
.submit-button:hover {
	background-color: var(--linkedin-blue-dark);
	box-shadow: 0 4px 12px rgba(0, 66, 130, 0.6);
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
		<h2 class="profile-header-title">Create Your Profile</h2>

		<c:if test="${not empty sessionScope.message}">
			<p class="message">${sessionScope.message}</p>
			<c:remove var="message" scope="session" />
		</c:if>

		<form class="form-container" action="ProfileServlet" method="POST" enctype="multipart/form-data" onsubmit="return validateFileInput()">

			<div class="profile-upload-container">
				<div class="upload-circle-container">
					<div class="upload-circle" onclick="triggerFileInput()" role="button" tabindex="0" aria-label="Upload profile picture">
						<img id="profile-img" src="images/default-profile.jpg" alt="Profile Picture" />
						<input type="file" id="profile-upload" name="profilePicture" accept="image/jpeg, image/png" />
						<div class="plus-button">+</div>
					</div>
				</div>
			</div>

			<label for="firstName">First Name:</label>
			<input type="text" id="firstName" name="firstName" maxlength="50" required>

			<label for="lastName">Last Name:</label>
			<input type="text" id="lastName" name="lastName" maxlength="50" required>

			<label for="email">Email:</label>
			<input type="email" id="email" name="email" maxlength="100" required>

			<label for="about">About:</label>
			<textarea id="about" name="about" rows="4" maxlength="1000" placeholder="Write a brief summary about yourself"></textarea>

			<label for="phone">Phone Number:</label>
			<input type="tel" id="phone" name="phone" pattern="[0-9]{10}" title="Enter 10-digit phone number" required>

			<label for="address">Address:</label>
			<textarea id="address" name="address" rows="4" maxlength="500" required></textarea>

			<label for="education">Highest Level of Education:</label>
			<input type="text" id="education" name="education" maxlength="100" required>

			<label for="workExperience">Work Experience (Optional):</label>
			<textarea id="workExperience" name="workExperience" rows="4" maxlength="1000"></textarea>

			<label for="skills">Skills (comma separated):</label>
			<input type="text" id="skills" name="skills" maxlength="255" required>

			<label for="resume">Upload Your Resume (PDF/DOCX):</label>
			<input type="file" id="resume" name="resume" accept=".pdf,.docx" required>

			<div class="button-container">
				<button type="button" onclick="window.location.href='Education_Details.jsp';">Add Education</button>
				<button type="button" onclick="window.location.href='Certificate.jsp';">Add Certificate</button>
			</div>

			<input type="hidden" name="userId" value="3" />
			<input type="hidden" name="action" value="saveProfile" />

			<button type="submit" class="submit-button">Create Profile</button>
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

		document.getElementById('profile-upload').addEventListener('change', previewImage);

		function validateFileInput() {
			const image = document.getElementById('profile-upload').files[0];
			const resume = document.getElementById('resume').files[0];

			if (image && !['image/jpeg', 'image/png'].includes(image.type)) {
				alert("Only JPG or PNG images are allowed for the profile picture.");
				return false;
			}

			if (resume && !['application/pdf', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document'].includes(resume.type)) {
				alert("Only PDF or DOCX files are allowed for the resume.");
				return false;
			}
			return true;
		}
	</script>
</body>
</html>
