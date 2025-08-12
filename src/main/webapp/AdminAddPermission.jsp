<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Add Permission - JobFinder</title>
<style>
body {
	font-family: Arial, sans-serif;
	background-color: #f9fafb;
	margin: 0;
	padding: 0;
	color: #333;
}

nav {
	background-color: #004080;
	padding: 15px 20px;
	color: white;
	font-weight: bold;
}

nav a {
	color: white;
	margin-right: 20px;
	text-decoration: none;
}

nav a.active {
	text-decoration: underline;
}

.container {
	max-width: 600px;
	margin: 40px auto;
	background-color: white;
	padding: 30px 40px;
	border-radius: 8px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

h1 {
	color: #004080;
	margin-bottom: 25px;
}

label {
	display: block;
	margin-top: 15px;
	font-weight: 600;
}

input[type="text"], textarea {
	width: 100%;
	padding: 10px 12px;
	margin-top: 8px;
	border: 1px solid #ccc;
	border-radius: 4px;
	font-size: 1rem;
	box-sizing: border-box;
}

textarea {
	resize: vertical;
	min-height: 80px;
}

.btn-submit {
	margin-top: 25px;
	background-color: #004080;
	color: white;
	border: none;
	padding: 12px 25px;
	font-weight: 700;
	font-size: 1rem;
	border-radius: 5px;
	cursor: pointer;
	transition: background-color 0.3s ease;
}

.btn-submit:hover {
	background-color: #003366;
}

.btn-back {
	display: inline-block;
	margin-top: 20px;
	color: #004080;
	text-decoration: none;
	font-weight: 600;
}

.btn-back:hover {
	text-decoration: underline;
}
</style>
</head>
<body>

	<nav>
		<a href="Admin_dashboard.jsp">Dashboard</a> <a
			href="UserManagement.jsp">Users</a> <a href="RolesManagement.jsp">Roles</a>
		<a href="Permissions.jsp" class="active">Permissions</a>
	</nav>

	<div class="container">
		<h1>Add New Permission</h1>

		<form action="AddPermissionController" method="post">
			<label for="permissionName">Permission Name</label> <input
				type="text" id="permissionName" name="permissionName"
				placeholder="Enter permission name" required /> <label
				for="description">Description</label>
			<textarea id="description" name="description"
				placeholder="Enter description (optional)"></textarea>

			<button type="submit" class="btn-submit">Add Permission</button>
		</form>

		<a href="Permissions.jsp" class="btn-back">&larr; Back to
			Permissions</a>
	</div>

</body>
</html>
