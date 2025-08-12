<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Sign Up - JobFinder</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	background-color: #f4f4f4;
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
}

.signup-container {
	background-color: white;
	padding: 40px;
	border-radius: 12px;
	box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
	width: 100%;
	max-width: 420px;
}

.signup-container h2 {
	margin-bottom: 25px;
	text-align: center;
	color: #0A66C2;
}

.signup-container form input[type="text"], .signup-container form input[type="email"],
	.signup-container form input[type="password"] {
	width: 100%;
	padding: 12px;
	margin-bottom: 18px;
	border: 1px solid #ccc;
	border-radius: 6px;
}

.signup-container form input[type="submit"] {
	width: 100%;
	background-color: #0A66C2;
	color: white;
	border: none;
	padding: 12px;
	border-radius: 6px;
	font-size: 16px;
	cursor: pointer;
	transition: background-color 0.3s;
}

.signup-container form input[type="submit"]:hover {
	background-color: #004182;
}

.google-signup {
	text-align: center;
	margin-top: 15px;
}

.google-signup a {
	color: #0A66C2;
	text-decoration: none;
	font-weight: bold;
}

.signup-container .login-link {
	text-align: center;
	margin-top: 20px;
}

.login-link a {
	color: #555;
	text-decoration: none;
}

.login-link a:hover {
	text-decoration: underline;
}
</style>
</head>
<body>
	<div class="signup-container">
		<h2>Create your account</h2>
		<form action="RecruiterController" method="POST">
			<input type="text" name="fullname" placeholder="Full Name" required />
			<input type="email" name="email" placeholder="Email" required /> <input
				type="password" name="password" placeholder="Password" required />
			<input type="hidden" name="action" value="register"> <input
				type="submit" value="Sign Up" />
		</form>

		<div class="google-signup">
			<p>
				Or sign up with <a href="#">Google</a>
			</p>
		</div>

		<div class="login-link">
			<p>
				Already have an account? <a href="Login.jsp">Login here</a>
			</p>
		</div>
	</div>
</body>
</html>
