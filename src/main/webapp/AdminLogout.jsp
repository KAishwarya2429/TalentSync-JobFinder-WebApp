<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
// Invalidate user session
if (session != null) {
	session.invalidate();
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Logout - JobFinder Admin</title>
<meta http-equiv="refresh" content="3;url=adminlogin.jsp" />
<!-- Roboto font -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body {
	background-color: #0077b5;
	color: white;
	font-family: 'Roboto', sans-serif;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	margin: 0;
	flex-direction: column;
	text-align: center;
}

.logout-message {
	background: rgba(255, 255, 255, 0.1);
	padding: 30px 40px;
	border-radius: 12px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
	max-width: 400px;
}

h1 {
	font-weight: 700;
	margin-bottom: 15px;
	font-size: 2.4rem;
}

p {
	font-size: 1.1rem;
	margin-bottom: 10px;
}

.redirect-info {
	font-size: 0.9rem;
	opacity: 0.8;
}
</style>
</head>
<body>
	<div class="logout-message">
		<h1>Logged Out Successfully</h1>
		<p>Thank you for using JobFinder Admin Panel.</p>
		<p class="redirect-info">You will be redirected to the login page
			shortly.</p>
	</div>
</body>
</html>
