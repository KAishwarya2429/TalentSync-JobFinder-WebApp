<%@page import="java.sql.*"%>
<%@page import="talentsync.connectionprovider.ConnectionProvider"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard | JobFinder</title>
<link rel="stylesheet"
    href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link
    href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css"
    rel="stylesheet">
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f3f2ef;
}

.navbar {
    background-color: #0077b5;
}

.navbar-brand, .nav-link {
    color: white !important;
    font-weight: 500;
}

.nav-link:hover {
    text-decoration: underline;
}

.card {
    border: none;
    border-radius: 12px;
    background: white;
    color: #333;
    box-shadow: 0 6px 12px rgba(0, 0, 0, 0.1);
    transition: transform 0.2s ease;
}

.card:hover {
    transform: translateY(-5px);
}

.card-title {
    font-size: 18px;
    font-weight: 600;
    color: #0077b5;
}

.card-text {
    font-size: 28px;
    font-weight: bold;
    color: #222;
}

.icon {
    font-size: 35px;
    color: #0077b5;
}

.card-body {
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.recent-activities {
    background-color: white;
    border-radius: 10px;
    padding: 20px;
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
}

.recent-activities h5 {
    margin-bottom: 20px;
    color: #0077b5;
}

.recent-activities li {
    padding: 8px 0;
    border-bottom: 1px solid #e0e0e0;
}
</style>
</head>
<body>

<%
    int totalJobs = 0, totalUsers = 0, totalCandidates = 0, totalApplications = 0;
    try (Connection conn = ConnectionProvider.getConnection()) {
        Statement stmt = conn.createStatement();

        ResultSet rs1 = stmt.executeQuery("SELECT COUNT(*) FROM job_posted");
        if (rs1.next()) totalJobs = rs1.getInt(1);

        ResultSet rs2 = stmt.executeQuery("SELECT COUNT(*) FROM users");
        if (rs2.next()) totalUsers = rs2.getInt(1);

        ResultSet rs3 = stmt.executeQuery("SELECT COUNT(*) FROM candidates");
        if (rs3.next()) totalCandidates = rs3.getInt(1);

        ResultSet rs4 = stmt.executeQuery("SELECT COUNT(*) FROM apply");
        if (rs4.next()) totalApplications = rs4.getInt(1);

    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<nav class="navbar navbar-expand-lg navbar-dark">
    <a class="navbar-brand" href="#">🛠 Admin Panel</a>
    <div class="collapse navbar-collapse">
        <ul class="navbar-nav ml-auto">
           
            <li class="nav-item"><a class="nav-link" href="AdminSetting.jsp">Settings</a></li>
            <li class="nav-item"><a class="nav-link" href="AdminLogout.jsp">Logout</a></li>
        </ul>
    </div>
</nav>

<div class="container mt-4">
    <div class="row text-center">

        <div class="col-md-3 mb-4">
            <a href="AdminTotalJob.jsp" style="text-decoration: none;">
                <div class="card p-3">
                    <div class="card-body">
                        <i class="fas fa-briefcase icon"></i>
                        <div>
                            <h5 class="card-title">Total Jobs</h5>
                            <p class="card-text"><%= totalJobs %></p>
                        </div>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-3 mb-4">
            <a href="AdminTotalUsers.jsp" style="text-decoration: none;">
                <div class="card p-3">
                    <div class="card-body">
                        <i class="fas fa-building icon"></i>
                        <div>
                            <h5 class="card-title">Employers</h5>
                            <p class="card-text"><%= totalUsers %></p>
                        </div>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-3 mb-4">
            <a href="AdminCandidates.jsp" style="text-decoration: none;">
                <div class="card p-3">
                    <div class="card-body">
                        <i class="fas fa-users icon"></i>
                        <div>
                            <h5 class="card-title">Candidates</h5>
                            <p class="card-text"><%= totalCandidates %></p>
                        </div>
                    </div>
                </div>
            </a>
        </div>

        <div class="col-md-3 mb-4">
            <a href="AdminApplications.jsp" style="text-decoration: none;">
                <div class="card p-3">
                    <div class="card-body">
                        <i class="fas fa-file-alt icon"></i>
                        <div>
                            <h5 class="card-title">Applications</h5>
                            <p class="card-text"><%= totalApplications %></p>
                        </div>
                    </div>
                </div>
            </a>
        </div>

    </div>

    <div class="recent-activities mt-4">
        <h5>Recent Activities</h5>
        <ul>
            <li><i class="fas fa-plus-circle text-success"></i> New job posted: <strong>Frontend Developer</strong></li>
            <li><i class="fas fa-user-plus text-info"></i> Candidate registered: <strong>John Doe</strong></li>
            <li><i class="fas fa-check-circle text-primary"></i> Employer approved: <strong>XYZ Tech</strong></li>
            <li><i class="fas fa-paper-plane text-warning"></i> Application from <strong>Jane Smith</strong></li>
        </ul>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
