<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" session="true"%>
<%@ page import="jakarta.servlet.http.HttpSession"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apply for a Job</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<style>
body {
	background-color: #f0f2f5;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.container {
	max-width: 600px;
	background-color: #ffffff;
	padding: 30px;
	margin-top: 50px;
	border-radius: 10px;
	box-shadow: 0 10px 20px rgba(0, 0, 0, 0.1);
}

h3 {
	text-align: center;
	margin-bottom: 30px;
	font-weight: 600;
}

.form-group label {
	font-weight: 500;
}

.btn-primary {
	width: 100%;
	font-weight: 500;
	border-radius: 8px;
}

.alert {
	margin-bottom: 20px;
}
</style>
</head>
<body>
	<div class="container">
		<h3>Apply for a Job</h3>

		<%-- Display session message if available --%>
		<%
		String message = (String) session.getAttribute("message");
		if (message != null) {
		%>
		<div class="alert alert-info text-center">
			<%=message%>
		</div>
		<%
		session.removeAttribute("message");
		}
		%>

		<form action="RecruiterController" method="post"
			enctype="multipart/form-data">

			<!-- Recruiter ID -->
			<input type="hidden" name="recruiterId" value="1" />

			<!-- Action -->
			<input type="hidden" name="action" value="addCandidate" />

			<div class="form-group">
				<label for="candidateName">Full Name</label> <input type="text"
					class="form-control" id="candidateName" name="candidateName"
					required>
			</div>

			<div class="form-group">
				<label for="email">Email</label> <input type="email"
					class="form-control" id="email" name="email" required>
			</div>

			<div class="form-group">
				<label for="appliedFor">Position Applied For</label> <input
					type="text" class="form-control" id="appliedFor" name="appliedFor"
					required>
			</div>

			<div class="form-group">
				<label for="resume">Upload Resume (PDF, DOC, DOCX)</label> <input
					type="file" class="form-control-file" id="resume" name="resume"
					accept=".pdf,.doc,.docx" required>
			</div>

			<button type="submit" class="btn btn-primary">Submit
				Application</button>
		</form>

	</div>
</body>
</html>
