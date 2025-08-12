<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%
    String recruiterId = (String) session.getAttribute("recruiterId");
    String recruiterName = (String) session.getAttribute("recruiterName");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Send Message - Recruiter | JobFinder</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<style>
body {
	background-color: #f7f9fc;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.container {
	max-width: 700px;
	background-color: #fff;
	margin: 60px auto;
	padding: 30px 40px;
	border-radius: 12px;
	box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
}

h4 {
	font-weight: 600;
	margin-bottom: 25px;
	color: #333;
	text-align: center;
}

label {
	font-weight: 500;
	color: #555;
}

.form-control {
	border-radius: 8px;
	border: 1px solid #ced4da;
	transition: all 0.3s ease-in-out;
}

.form-control:focus {
	border-color: #007bff;
	box-shadow: 0 0 0 0.1rem rgba(0, 123, 255, 0.25);
}

textarea.form-control {
	resize: vertical;
}

button.btn-primary {
	border-radius: 8px;
	padding: 10px 20px;
	font-weight: 500;
	transition: 0.3s;
}

button.btn-primary:hover {
	background-color: #0056b3;
	border-color: #004494;
}
</style>
</head>
<body>

	<div class="container">
		<h4>Send a Message</h4>
		<form action="SendMessageServlet" method="post">
			<input type="hidden" name="recruiterId" value="<%= recruiterId %>">
			<div class="form-group">
				<label for="senderName">Your Name</label> <input type="text"
					class="form-control" id="senderName" name="senderName"
					value="<%= recruiterName %>" required>
			</div>
			<div class="form-group">
				<label for="senderEmail">Your Email</label> <input type="email"
					class="form-control" id="senderEmail" name="senderEmail" required>
			</div>
			<div class="form-group">
				<label for="subject">Subject</label> <input type="text"
					class="form-control" id="subject" name="subject" required>
			</div>
			<div class="form-group">
				<label for="messageBody">Message</label>
				<textarea class="form-control" id="messageBody" name="messageBody"
					rows="5" required></textarea>
			</div>
			<div class="text-center">
				<button type="submit" class="btn btn-primary">Send Message</button>
			</div>
		</form>
	</div>
</body>
</html>
