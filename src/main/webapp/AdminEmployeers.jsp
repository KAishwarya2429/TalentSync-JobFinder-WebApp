<%@ page import="java.sql.*"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employers | Admin Dashboard</title>
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #f9f9f9;
	font-family: 'Segoe UI', sans-serif;
}

.navbar {
	background-color: #0077b5;
}

.navbar-brand, .nav-link {
	color: white !important;
}

.container {
	margin-top: 30px;
}

.card {
	margin-bottom: 20px;
	border: none;
	border-radius: 12px;
	box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
}

.card-title {
	font-size: 20px;
	font-weight: 600;
}

.card-text {
	font-size: 14px;
	color: #333;
}
</style>
</head>
<body>

	<!-- Navbar -->
	<nav class="navbar navbar-expand-lg navbar-dark">
		<a class="navbar-brand" href="#">🛠 Admin Panel</a>
		<div class="collapse navbar-collapse">
			<ul class="navbar-nav ml-auto">
				<li class="nav-item"><a class="nav-link" href="total_jobs.jsp">Dashboard</a></li>
				<li class="nav-item"><a class="nav-link" href="Manage_Jobs.jsp">Job
						Management</a></li>
				<li class="nav-item"><a class="nav-link"
					href="UserManagement.jsp">User Management</a></li>
				<li class="nav-item"><a class="nav-link" href="Setting.jsp">Settings</a></li>
				<li class="nav-item"><a class="nav-link" href="Logout.jsp">Logout</a></li>
			</ul>
		</div>
	</nav>

	<div class="container">
		<h3 class="mb-4">Registered Employers</h3>
		<div class="row">

			<%
			Connection conn = null;
			Statement stmt = null;
			ResultSet rs = null;

			try {
				Class.forName("com.mysql.cj.jdbc.Driver");
				conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/jobfinder_db", "root", "your_password_here");
				stmt = conn.createStatement();
				rs = stmt.executeQuery("SELECT * FROM company");

				while (rs.next()) {
			%>
			<div class="col-md-4">
				<div class="card p-3">
					<div class="card-body">
						<h5 class="card-title">
							<i class="fas fa-building mr-2"></i><%=rs.getString("company_name")%></h5>
						<p class="card-text">
							<strong>Email:</strong>
							<%=rs.getString("email")%><br> <strong>Location:</strong>
							<%=rs.getString("location") != null ? rs.getString("location") : "Not specified"%><br>
							<strong>Contact:</strong>
							<%=rs.getString("contact_number") != null ? rs.getString("contact_number") : "N/A"%>
						</p>
					</div>
				</div>
			</div>
			<%
			}
			} catch (Exception e) {
			out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
			} finally {
			if (rs != null)
			try {
				rs.close();
			} catch (Exception e) {
			}
			if (stmt != null)
			try {
				stmt.close();
			} catch (Exception e) {
			}
			if (conn != null)
			try {
				conn.close();
			} catch (Exception e) {
			}
			}
			%>

		</div>
	</div>

</body>
</html>
