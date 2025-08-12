<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Permissions Management - JobFinder</title>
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
	padding: 30px;
}

h1 {
	color: #004080;
}

table {
	border-collapse: collapse;
	width: 100%;
	margin-top: 20px;
	background-color: white;
}

th, td {
	border: 1px solid #ccc;
	padding: 12px 15px;
	text-align: left;
}

th {
	background-color: #004080;
	color: white;
}

tr:hover {
	background-color: #e6f0ff;
}

.btn {
	background-color: #004080;
	color: white;
	border: none;
	padding: 8px 14px;
	text-decoration: none;
	border-radius: 4px;
	font-size: 0.9rem;
	cursor: pointer;
}

.btn+.btn {
	margin-left: 10px;
}

.btn:hover {
	background-color: #003366;
}

.add-btn {
	margin-bottom: 15px;
	display: inline-block;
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
		<h1>Permissions Management</h1>

		<a href="AddPermission.jsp" class="btn add-btn">+ Add Permission</a>

		<table>
			<thead>
				<tr>
					<th>Permission ID</th>
					<th>Permission Name</th>
					<th>Description</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<!-- Sample static rows, replace with dynamic data later -->
				<tr>
					<td>1</td>
					<td>VIEW_JOBS</td>
					<td>Permission to view job listings</td>
					<td><a href="EditPermission.jsp?id=1" class="btn">Edit</a> <a
						href="DeletePermissionController?id=1" class="btn"
						onclick="return confirm('Delete this permission?');">Delete</a></td>
				</tr>
				<tr>
					<td>2</td>
					<td>POST_JOBS</td>
					<td>Permission to post new jobs</td>
					<td><a href="EditPermission.jsp?id=2" class="btn">Edit</a> <a
						href="DeletePermissionController?id=2" class="btn"
						onclick="return confirm('Delete this permission?');">Delete</a></td>
				</tr>
			</tbody>
		</table>
	</div>

</body>
</html>
