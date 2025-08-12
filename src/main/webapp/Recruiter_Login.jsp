<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC"
	crossorigin="anonymous">
<style type="text/css">
/* Full page height and center content */
body, html {
	height: 100%;
	margin: 0;
	background-color: white;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
	/* Flexbox centering */
	display: flex;
	justify-content: center;
	align-items: center;
}

/* Container box styling */
.container1 {
	width: 400px;
	padding: 30px 40px;
	border: 1px solid #ddd;
	border-radius: 8px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	background-color: #fff;
	box-sizing: border-box;
}

/* Heading style */
.head1 {
	font-size: 24px;
	font-weight: 600;
	color: #333;
	margin-bottom: 24px;
	text-align: center;
}

/* LinkedIn blue button style */
.btn-primary {
	background-color: #0A66C2;
	border-color: #0A66C2;
	font-weight: 600;
	font-size: 16px;
	padding: 10px 0;
	width: 100%;
	border-radius: 4px;
	transition: background-color 0.3s ease;
}

.btn-primary:hover, .btn-primary:focus {
	background-color: #004182;
	border-color: #004182;
	outline: none;
	box-shadow: 0 0 6px #004182aa;
}

/* Forgot password link styling */
.head1 a {
	display: block;
	text-align: center;
	margin-top: 18px;
	font-size: 14px;
	color: #0A66C2;
	text-decoration: none;
	font-weight: 500;
}

.head1 a:hover {
	text-decoration: underline;
}

.signup-link {
	text-align: center;
	margin-top: 15px;
	font-size: 14px;
}

.signup-link a {
	color: #0077b5;
	text-decoration: none;
}

.signup-link a:hover {
	text-decoration: underline;
}

/* Google Button */
.google-btn {
	margin-top: 20px;
	border: 1px solid #ccc;
	border-radius: 8px;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 10px;
	cursor: pointer;
	transition: background 0.3s ease;
}

.google-btn:hover {
	background: #f2f2f2;
}

.google-btn img {
	width: 20px;
	margin-right: 10px;
}

/* Animation */
@
keyframes fadeIn {from { opacity:0;
	transform: translateY(30px);
}

to {
	opacity: 1;
	transform: translateY(0);
}
}
</style>
</head>
<body>

	<div class="container container1">
		<div class="head1">Recruiter Login Page</div>
		<%
		String message = "";
		if (session.getAttribute("message") != null) {
			message = "" + session.getAttribute("message");
		%>
		<div class="alert alert-primary head1" role="alert">
			<%=message%>
		</div>
		<%
		}
		%>

		<form method="post" action="RecruiterController">
			<input type="hidden" name="action" value="login">

			<div class="mb-3">
				<label for="exampleInputEmail1" class="form-label">Email
					address</label> <input type="email" class="form-control" id="email"
					name="email">

			</div>
			<div class="mb-3">
				<label for="exampleInputPassword1" class="form-label">Password</label>
				<input type="password" class="form-control" id="password"
					name="password">
			</div>

			<div class="container text-center">
				<button type="submit" class="btn btn-primary" name="but">Login</button>
			</div>
			<div class="head1">
				<a href="forgetpassword.jsp">Forget Passsword</a>
			</div>
			<div class="signup-link">
				<p>
					Don't have an account? <a href="SignUp.jsp">Sign Up</a>
				</p>
			</div>

			<div class="google-btn"
				onclick="location.href='https://accounts.google.com/signup'">
				<img
					src="https://www.gstatic.com/firebasejs/ui/2.0.0/images/auth/google.svg"
					alt="Google Logo"> <span>Sign up with Google</span>
			</div>

		</form>
	</div>
</body>
</html>