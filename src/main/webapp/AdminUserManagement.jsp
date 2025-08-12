<%@page import="talentsync.entities.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8" import="java.util.List, talentsync.entities.User"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>User Management - JobFinder</title>
<!-- Roboto font -->
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap"
	rel="stylesheet" />
<style>
body {
	font-family: 'Roboto', sans-serif;
	margin: 0;
	padding: 0;
	background-color: #f4f6f8;
}

nav {
	background-color: #2c3e50;
	color: white;
	padding: 15px 30px;
	display: flex;
	align-items: center;
	justify-content: space-between;
}

nav .logo {
	font-weight: 700;
	font-size: 1.3rem;
}

nav ul {
	list-style: none;
	margin: 0;
	padding: 0;
	display: flex;
	gap: 20px;
}

nav ul li a {
	color: white;
	text-decoration: none;
	font-weight: 500;
	padding: 6px 10px;
	border-radius: 4px;
}

nav ul li a.active, nav ul li a:hover {
	background-color: #1abc9c;
}

.container {
	display: flex;
	max-width: 1200px;
	margin: 30px auto;
	gap: 20px;
	padding: 0 15px;
}

aside.sidebar {
	background-color: white;
	padding: 20px;
	border-radius: 6px;
	width: 220px;
	box-shadow: 0 2px 6px rgb(0 0 0/ 0.1);
}

aside.sidebar h2 {
	margin-top: 0;
	margin-bottom: 15px;
	font-weight: 700;
	color: #34495e;
}

aside.sidebar ul {
	list-style: none;
	padding: 0;
	margin: 0;
}

aside.sidebar ul li a {
	display: block;
	padding: 10px 12px;
	color: #34495e;
	text-decoration: none;
	border-radius: 4px;
	font-weight: 500;
}

aside.sidebar ul li a.active, aside.sidebar ul li a:hover {
	background-color: #1abc9c;
	color: white;
}

section.main-content {
	background-color: white;
	flex-grow: 1;
	padding: 25px 30px;
	border-radius: 6px;
	box-shadow: 0 2px 6px rgb(0 0 0/ 0.1);
}

section.main-content h1 {
	margin-top: 0;
	margin-bottom: 20px;
	font-weight: 700;
	color: #2c3e50;
}

.action-btn {
	background-color: #1abc9c;
	border: none;
	padding: 8px 14px;
	color: white;
	font-weight: 600;
	border-radius: 4px;
	cursor: pointer;
	transition: background-color 0.3s ease;
}

.action-btn:hover {
	background-color: #16a085;
}

.add-user-btn {
	margin-bottom: 15px;
	font-size: 1rem;
}

table {
	width: 100%;
	border-collapse: collapse;
	font-size: 0.95rem;
}

table thead {
	background-color: #1abc9c;
	color: white;
}

table th, table td {
	padding: 12px 15px;
	text-align: left;
	border-bottom: 1px solid #ddd;
}

table tbody tr:hover {
	background-color: #f1f9f8;
}

table td[data-label]::before {
	content: attr(data-label) ": ";
	font-weight: 700;
	display: none;
}

@media ( max-width : 768px) {
	.container {
		flex-direction: column;
	}
	aside.sidebar {
		width: 100%;
		margin-bottom: 20px;
	}
	table, thead, tbody, th, td, tr {
		display: block;
		width: 100%;
	}
	table thead tr {
		display: none;
	}
	table tbody tr {
		margin-bottom: 20px;
		border-bottom: 2px solid #1abc9c;
		padding-bottom: 10px;
	}
	table td {
		padding-left: 50%;
		position: relative;
	}
	table td[data-label]::before {
		display: inline-block;
		position: absolute;
		left: 15px;
		top: 12px;
	}
}
</style>
</head>
<body>

	<nav>
		<div class="logo">JobFinder Admin Panel</div>
		<ul>
			<li><a href="Admin_dashboard.jsp">Dashboard</a></li>
			<li><a href="Settings.jsp">Settings</a></li>
			<li><a href="UserManagement.jsp" class="active">User
					Management</a></li>
			<li><a href="manage_jobs.jsp">Manage Jobs</a></li>
			<li><a href="logout.jsp">Logout</a></li>
		</ul>
	</nav>

	<div class="container">
		<aside class="sidebar">
			<h2>Management</h2>
			<ul>
				<li><a href="UserManagement.jsp" class="active">Users</a></li>
				<li><a href="RoleManagement.jsp">Roles</a></li>
				<li><a href="Permissions.jsp">Permissions</a></li>
			</ul>
		</aside>

		<section class="main-content">
			<h1>User Management</h1>

			<button class="action-btn add-user-btn"
				onclick="window.location.href='AddUser.jsp'">+ Add New User</button>

			<table>
				<thead>
					<tr>
						<th>User ID</th>
						<th>Full Name</th>
						<th>Email</th>
						<th>Role</th>
						<th>Status</th>
						<th>Actions</th>
					</tr>
				</thead>
				<tbody>
					<%
					List<User> users = (List<User>) request.getAttribute("users");
					if (users != null && !users.isEmpty()) {
						for (User user : users) {
					%>
					<tr>
						<td data-label="User ID"><%=user.getUser_id()%></td>
						<td data-label="Full Name"><%=user.getName()%></td>
						<td data-label="Email"><%=user.getEmail()%></td>
						<td data-label="Created At"><%=user.getCreated_at()%></td>
						<td data-label="Actions">
							<button class="action-btn"
								onclick="window.location.href='EditUser.jsp?id=<%=user.getUser_id()%>'">Edit</button>
							<form action="AdminController" method="POST"
								style="display: inline;">
								<input type="hidden" name="action" value="deleteUser" /> <input
									type="hidden" name="userId" value="<%=user.getUser_id()%>" />
								<button type="submit" class="action-btn"
									style="background-color: #d9534f;">Delete</button>
							</form>
						</td>
					</tr>
					<%
					}
					} else {
					%>
					<tr>
						<td colspan="5" style="text-align: center;">No users found.</td>
					</tr>
					<%
					}
					%>


				</tbody>
			</table>
		</section>
	</div>

	<script>
		// You can add your sidebar active link toggle or other JS here if needed
	</script>

</body>
</html>
