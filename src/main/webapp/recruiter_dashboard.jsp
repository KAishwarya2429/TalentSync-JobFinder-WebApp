<%@page import="talentsync.connectionprovider.ConnectionProvider"%>
<%@page import="talentsync.dao.RecruiterDao"%>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Recruiter Dashboard - JobPortal</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />

<!-- Google Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap"
	rel="stylesheet" />

<style>
body {
	font-family: 'Inter', sans-serif;
	background-color: #f4f7fa;
	margin: 0;
	min-height: 100vh;
}

/* Sidebar */
#sidebar {
	position: fixed;
	top: 0;
	left: 0;
	height: 100vh;
	width: 250px;
	background-color: #0a66c2;
	color: #fff;
	padding-top: 2rem;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

#sidebar .logo {
	font-weight: 700;
	font-size: 1.8rem;
	text-align: center;
	margin-bottom: 2rem;
	user-select: none;
}

#sidebar nav ul {
	list-style: none;
	padding: 0;
	margin: 0;
}

#sidebar nav ul li {
	padding: 1rem 2rem;
	cursor: pointer;
	font-weight: 600;
	transition: background-color 0.3s ease;
}

#sidebar nav ul li:hover, #sidebar nav ul li.active {
	background-color: #004182;
}

#sidebar nav ul li a {
	color: #cdd9f4;
	text-decoration: none;
	display: block;
	width: 100%;
}

#sidebar .post-job-btn {
	background-color: #fff;
	color: #0a66c2;
	border: none;
	border-radius: 50px;
	font-weight: 700;
	padding: 0.75rem 1.5rem;
	margin: 2rem auto;
	width: 80%;
	cursor: pointer;
	transition: background-color 0.3s ease;
}

#sidebar .post-job-btn:hover {
	background-color: #d0e2ff;
}

/* Content */
#content {
	margin-left: 250px;
	padding: 2.5rem 3rem;
	max-width: 1000px;
}

#content header {
	font-size: 2rem;
	font-weight: 700;
	margin-bottom: 2rem;
	color: #0a66c2;
}

/* KPI Cards */
.kpi-cards {
	display: grid;
	grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
	gap: 1.8rem;
	margin-bottom: 2rem;
}

.card-kpi {
	background: #fff;
	border-radius: 15px;
	padding: 1.8rem 2rem;
	box-shadow: 0 5px 15px rgba(10, 102, 194, 0.12);
	display: flex;
	flex-direction: column;
	align-items: flex-start;
	cursor: default;
	transition: transform 0.3s ease;
}

.card-kpi:hover {
	transform: translateY(-8px);
}

.card-kpi svg {
	width: 50px;
	height: 50px;
	margin-bottom: 1rem;
	fill: #0a66c2;
}

.card-kpi .number {
	font-size: 2rem;
	font-weight: 700;
	color: #0a66c2;
	margin-bottom: 0.3rem;
}

.card-kpi .label {
	font-size: 1.1rem;
	color: #555;
	margin-bottom: 1.2rem;
}

.card-kpi a.btn {
	align-self: stretch;
	text-align: center;
	font-weight: 600;
	border-radius: 50px;
	padding: 0.6rem 0;
	background-color: #0a66c2;
	color: white;
	transition: background-color 0.3s ease;
}

.card-kpi a.btn:hover {
	background-color: #004182;
	color: white;
}

/* Recent Activity */
.recent-activity {
	background: white;
	padding: 1.8rem 2rem;
	border-radius: 15px;
	box-shadow: 0 5px 15px rgba(10, 102, 194, 0.1);
}

.recent-activity h3 {
	margin-bottom: 1.3rem;
	color: #0a66c2;
	font-weight: 700;
}

.recent-activity ul {
	padding-left: 1rem;
	color: #444;
}

.recent-activity li {
	margin-bottom: 1rem;
	font-size: 1.05rem;
}

/* Responsive */
@media ( max-width : 768px) {
	#sidebar {
		width: 60px;
		padding-top: 1rem;
	}
	#sidebar .logo {
		font-size: 1rem;
		margin-bottom: 1rem;
		writing-mode: vertical-rl;
		transform: rotate(180deg);
	}
	#sidebar nav ul {
		display: flex;
		flex-direction: column;
		gap: 0.6rem;
		padding: 0;
		margin: 0;
	}
	#sidebar nav ul li {
		padding: 0;
	}
	#sidebar nav ul li a {
		display: block;
		padding: 0.75rem 1rem;
		font-weight: 600;
		color: #cdd9f4;
		text-decoration: none;
		border-radius: 8px;
		transition: background-color 0.3s ease, color 0.3s ease;
		text-align: center;
	}
	#sidebar nav ul li a:hover, #sidebar nav ul li.active>a {
		background-color: #fff;
		color: #0a66c2;
		box-shadow: 0 4px 8px rgba(0, 70, 130, 0.3);
	}
	#sidebar .post-job-btn {
		display: none;
	}
	#content {
		margin-left: 60px;
		padding: 1.5rem;
		max-width: 100%;
	}
}
</style>
</head>
<body>

	<!-- Sidebar -->
	<div id="sidebar">
		<div class="logo">JobFinder</div>
		<nav>
			<ul>
				<li class="active"><a href="#">Dashboard</a></li>
				<li><a href="RecruiterJobs.jsp">Job Post</a></li>
				<li><a href="RecruiterPost.jsp">Post</a></li>
				<li><a href="RecruiterCandidates.jsp">Candidates</a></li>
				<li><a href="RecruiterMessage.jsp">Messages</a></li>
				<li><a href="SettingsRecruiter.jsp">Settings</a></li>
			</ul>
		</nav>
		<a href="RecrutierProfile.jsp" class="post-job-btn">Create Profile</a>
	</div>


	<!-- Main content -->
	<div id="content">
		<header>Welcome Back, Recruiter!</header>

		<section class="kpi-cards">
			<!-- Jobs Posted -->
			<%@ page import="java.sql.*"%>
			<%
			int totalJobs = 0;
			try {
				Class.forName("org.postgresql.Driver");
				Connection conn = DriverManager.getConnection("jdbc:postgresql://localhost:5432/talentsync", "postgres",
				"password");
				Statement stmt = conn.createStatement();
				ResultSet rs = stmt.executeQuery("SELECT COUNT(*) AS total FROM job_posted");
				if (rs.next()) {
					totalJobs = rs.getInt("total");
				}
				rs.close();
				stmt.close();
				conn.close();
			} catch (Exception e) {
				e.printStackTrace();
			}
			%>

			<div class="card-kpi">
				<svg viewBox="0 0 24 24">
        <path
						d="M4 3h16a1 1 0 011 1v16a1 1 0 01-1 1H4a1 1 0 01-1-1V4a1 1 0 011-1zm0 2v14h16V5H4zm3 4h10v2H7V9zm0 4h10v2H7v-2z" />
    </svg>
				<div class="number"><%=totalJobs%></div>
				<div class="label">Jobs Posted</div>
				<a href="RecruiterJobPosted.jsp" class="btn">View Jobs</a>
			</div>

			<div class="card-kpi">
    <svg viewBox="0 0 24 24">
        <path
            d="M4 3h16a1 1 0 011 1v16a1 1 0 01-1 1H4a1 1 0 01-1-1V4a1 1 0 011-1zm0 2v14h16V5H4zm3 4h10v2H7V9zm0 4h10v2H7v-2z" />
    </svg>

    <div class="number">
        <%
            int totalPosts = 0;
            try (Connection conn = talentsync.connectionprovider.ConnectionProvider.getConnection();
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM recruiter_post")) {
                if (rs.next()) {
                    totalPosts = rs.getInt(1);
                }
            } catch (Exception e) {
                out.println("<span style='color:red;'>Error</span>");
            }
            out.print(totalPosts);
        %>
    </div>

    <div class="label">New Post</div>
    <a href="RecruiterTotalPost.jsp" class="btn">Posted Jobs</a>
</div>
			

			<!-- Candidates -->
			<div class="card-kpi">
    <svg viewBox="0 0 24 24">
        <path d="M12 12a5 5 0 100-10 5 5 0 000 10zm0 2c-3 0-6 1.5-6 4.5V20h12v-1.5c0-3-3-4.5-6-4.5z" />
    </svg>
    <div class="number">
        <%
            int totalCandidates = 0;
            try (Connection conn = ConnectionProvider.getConnection();
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM candidates")) {
                if (rs.next()) {
                    totalCandidates = rs.getInt(1);
                }
            } catch (Exception e) {
                totalCandidates = 0; // fallback in case of error
            }
            out.print(totalCandidates);
        %>
    </div>
    <div class="label">Candidates Applied</div>
    <a href="CandidatesApplied.jsp" class="btn">View Candidates</a>
</div>
			

			<!-- Interviews -->
			<div class="card-kpi">
    <svg viewBox="0 0 24 24">
        <path d="M19 4h-1V2h-2v2H8V2H6v2H5a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2V6a2 2 0 00-2-2zM5 20V9h14v11H5z" />
    </svg>
    <div class="number">
        <%
            int totalInterviews = 0;
            try (Connection conn = ConnectionProvider.getConnection();
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM interview_schedule")) {
                if (rs.next()) {
                    totalInterviews = rs.getInt(1);
                }
            } catch (Exception e) {
                totalInterviews = 0;
            }
            out.print(totalInterviews);
        %>
    </div>
    <div class="label">Interviews Scheduled</div>
    <a href="viewinterviews.jsp" class="btn">View Interviews</a>
</div>
			

			<!-- Messages -->
			<%@ page import="java.sql.*" %>
<%@ page import="talentsync.connectionprovider.ConnectionProvider" %>

<%
    int totalMessages = 0;
    try (Connection conn = ConnectionProvider.getConnection();
         Statement stmt = conn.createStatement();
         ResultSet rs = stmt.executeQuery("SELECT COUNT(*) FROM message")) {

        if (rs.next()) {
            totalMessages = rs.getInt(1);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<div class="card-kpi">
    <svg viewBox="0 0 24 24">
        <path d="M2 4h20v14H6l-4 4V4z" />
    </svg>
    <div class="number"><%= totalMessages %></div>
    <div class="label">New Messages</div>
    <a href="messages.jsp" class="btn">Inbox</a>
</div>
			

		</section>

		<section class="recent-activity">
			<h3>Recent Activity</h3>
			<ul>
				<li>Job "Java Developer" received 10 new applications.</li>
				<li>Interview scheduled with John Doe on 2025-05-25.</li>
				<li>Candidate Jane Smith accepted the offer.</li>
				<li>Profile updated successfully.</li>
			</ul>
		</section>
	</div>

	<!-- Bootstrap JS Bundle (Popper + Bootstrap) -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
