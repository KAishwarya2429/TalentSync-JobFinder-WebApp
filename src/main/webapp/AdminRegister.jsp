<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Welcome Admin - JobFinder</title>
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
	rel="stylesheet">
<style>
body {
	margin: 0;
	padding: 0;
	font-family: 'Poppins', sans-serif;
	background: linear-gradient(135deg, #0077b5, #003f6b);
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
	color: #fff;
}

.welcome-container {
	text-align: center;
	background: rgba(255, 255, 255, 0.08);
	padding: 50px 40px;
	border-radius: 20px;
	box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
	animation: fadeIn 1.2s ease-in-out;
}

.welcome-container h1 {
	font-size: 36px;
	font-weight: 600;
	margin-bottom: 10px;
}

.welcome-container p {
	font-size: 18px;
	margin-bottom: 30px;
}

.check-icon {
	font-size: 70px;
	color: #00ffbb;
	margin-bottom: 20px;
}

.spinner {
	margin: 0 auto;
	width: 40px;
	height: 40px;
	border: 4px solid #ffffff70;
	border-top: 4px solid #fff;
	border-radius: 50%;
	animation: spin 1s linear infinite;
}

@
keyframes spin { 0% {
	transform: rotate(0);
}

100
%
{
transform
:
rotate(
360deg
);
}
}
@
keyframes fadeIn { 0% {
	opacity: 0;
	transform: translateY(20px);
}
100
%
{
opacity
:
1;
transform
:
translateY(
0
);
}
}
</style>
<script>
	// Redirect to admin login after 4 seconds
	window.onload = function() {
		setTimeout(function() {
			window.location.href = "Admin_dashboard.jsp";
		}, 4000);
	};
</script>
</head>
<body>
	<div class="welcome-container">
		<div class="check-icon">✔</div>
		<h1>Welcome, Admin!</h1>
		<p>Login successful. Redirecting to your Admin Panel...</p>
		<div class="spinner"></div>
	</div>
</body>
</html>
