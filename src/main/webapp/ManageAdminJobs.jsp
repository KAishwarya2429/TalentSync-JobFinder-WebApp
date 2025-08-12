<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Manage Jobs - Admin Panel</title>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
	rel="stylesheet">

<style>
body {
	font-family: 'Poppins', sans-serif;
	background-color: #f4f6f9;
	margin: 0;
}

.navbar {
	background-color: #0077b5;
	color: white;
	padding: 15px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.navbar a {
	color: white;
	margin-left: 20px;
	text-decoration: none;
	font-weight: 500;
}

.container {
	padding: 40px;
}

h1 {
	font-size: 26px;
	color: #0077b5;
	margin-bottom: 30px;
}

table {
	width: 100%;
	border-collapse: collapse;
	background-color: white;
	border-radius: 10px;
	box-shadow: 0 6px 15px rgba(0, 0, 0, 0.08);
	overflow: hidden;
}

th, td {
	padding: 16px;
	text-align: left;
}

th {
	background-color: #0077b5;
	color: white;
	font-weight: 600;
}

tr:nth-child(even) {
	background-color: #f2f2f2;
}

.actions i {
	margin-right: 10px;
	cursor: pointer;
}

.actions i:hover {
	color: #0077b5;
}

.add-btn {
	background-color: #0077b5;
	color: white;
	padding: 10px 20px;
	margin-bottom: 20px;
	border: none;
	border-radius: 8px;
	cursor: pointer;
	font-weight: 500;
}

.add-btn:hover {
	background-color: #005c91;
}
</style>
</head>
<body>

	<div class="navbar">
		<div>
			<strong>JobFinder Admin Panel</strong>
		</div>
		<div>
			<a href="Admin_dashboard.jsp">Dashboard</a> <a href="Manage_Jobs.jsp">Manage
				Jobs</a> <a href="Reports.jsp">Reports</a> <a href="Logout.jsp">Logout</a>
		</div>
	</div>

	<div class="container">
		<h1>Manage Job Postings</h1>

		<button class="add-btn" onclick="location.href='Add_Jobs.jsp'">
			<i class="fas fa-plus-circle"></i> Add New Job
		</button>

		<table>
			<thead>
				<tr>
					<th>Job ID</th>
					<th>Title</th>
					<th>Company</th>
					<th>Location</th>
					<th>Posted Date</th>
					<th>Actions</th>
				</tr>
			</thead>
			<tbody>
				<!-- Sample Static Data (Replace with JSTL/Servlet Output) -->
				<tr>
					<td>101</td>
					<td>Frontend Developer</td>
					<td>ABC Corp</td>
					<td>Mumbai</td>
					<td>May 15, 2025</td>
					<td class="actions"><i class="fas fa-edit" title="Edit"></i> <i
						class="fas fa-trash-alt" title="Delete"></i></td>
				</tr>
				<tr>
					<td>102</td>
					<td>Java Backend Engineer</td>
					<td>XYZ Tech</td>
					<td>Bangalore</td>
					<td>May 17, 2025</td>
					<td class="actions"><i class="fas fa-edit" title="Edit"></i> <i
						class="fas fa-trash-alt" title="Delete"></i></td>
				</tr>
				<!-- Dynamic Data Ends -->
			</tbody>
		</table>
	</div>

</body>
</html>
