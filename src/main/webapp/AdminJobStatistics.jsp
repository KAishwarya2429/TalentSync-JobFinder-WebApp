<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>Job Statistics - JobFinder Admin</title>
<link
	href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap"
	rel="stylesheet" />
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
	crossorigin="anonymous" referrerpolicy="no-referrer" />
<style>
body {
	margin: 0;
	font-family: 'Poppins', sans-serif;
	background: #f4f6f9;
	color: #333;
}

.navbar {
	background-color: #0077b5;
	color: white;
	padding: 15px 30px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.navbar h1 {
	font-size: 24px;
	margin: 0;
}

.navbar a {
	color: white;
	margin-left: 20px;
	text-decoration: none;
	font-weight: 500;
}

.container {
	padding: 40px;
	max-width: 1000px;
	margin: auto;
}

.page-title {
	font-size: 28px;
	font-weight: 600;
	margin-bottom: 30px;
}

table {
	width: 100%;
	border-collapse: collapse;
	background: white;
	border-radius: 8px;
	overflow: hidden;
	box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
}

th, td {
	padding: 15px 20px;
	text-align: left;
	border-bottom: 1px solid #ddd;
	font-size: 16px;
}

th {
	background-color: #0077b5;
	color: white;
	font-weight: 600;
}

tr:hover {
	background-color: #f1f9ff;
}

.back-btn {
	display: inline-block;
	margin-bottom: 20px;
	background-color: #0077b5;
	color: white;
	padding: 10px 18px;
	border-radius: 6px;
	text-decoration: none;
	font-weight: 600;
	transition: background-color 0.3s ease;
}

.back-btn:hover {
	background-color: #005a87;
}
</style>
</head>
<body>

	<div class="navbar">
		<h1>JobFinder Admin Panel</h1>
		<div>
			<a href="Admin_dashboard.jsp">Dashboard</a> <a href="manage_jobs.jsp">Manage
				Jobs</a> <a href="reports.jsp">Reports</a> <a href="logout.jsp">Logout</a>
		</div>
	</div>

	<div class="container">
		<a href="Reports.jsp" class="back-btn"><i
			class="fas fa-arrow-left"></i> Back to Reports</a>

		<div class="page-title">Job Statistics</div>

		<table>
			<thead>
				<tr>
					<th>Job ID</th>
					<th>Title</th>
					<th>Company</th>
					<th>Status</th>
					<th>Applications</th>
					<th>Date Posted</th>
				</tr>
			</thead>
			<tbody>
				<tr>
					<td>J1001</td>
					<td>Software Developer</td>
					<td>TechCorp</td>
					<td>Active</td>
					<td>124</td>
					<td>2025-04-10</td>
				</tr>
				<tr>
					<td>J1002</td>
					<td>UI/UX Designer</td>
					<td>Designify</td>
					<td>Closed</td>
					<td>89</td>
					<td>2025-03-28</td>
				</tr>
				<tr>
					<td>J1003</td>
					<td>Data Analyst</td>
					<td>DataWorks</td>
					<td>Active</td>
					<td>76</td>
					<td>2025-04-15</td>
				</tr>
				<tr>
					<td>J1004</td>
					<td>Project Manager</td>
					<td>BizSolutions</td>
					<td>Active</td>
					<td>45</td>
					<td>2025-04-05</td>
				</tr>
				<tr>
					<td>J1005</td>
					<td>DevOps Engineer</td>
					<td>CloudNet</td>
					<td>Closed</td>
					<td>102</td>
					<td>2025-03-20</td>
				</tr>
			</tbody>
		</table>
	</div>

</body>
</html>
