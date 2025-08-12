<%@page import="talentsync.dao.JobDAO"%>
<%@ page import="talentsync.dao.JobDAO" %>
<%@ page import="talentsync.entities.JobPosted" %>
<%@ page import="java.sql.*,java.util.*" %>
<%
    Class.forName("org.postgresql.Driver");
    Connection con = DriverManager.getConnection("jdbc:postgresql://localhost:5432/talentsync","postgres","password");

    JobDAO dao = new JobDAO(con);
    List<JobPosted> jobs = dao.getAllJobs();
%>
<!DOCTYPE html>
<html>
<head>
<title>All Job Posts</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2>All Job Posts</h2>
    <table class="table table-bordered table-hover">
        <thead class="thead-dark">
            <tr>
                <th>Job ID</th>
                <th>Title</th>
                <th>Company</th>
                <th>Location</th>
                <th>Type</th>
                <th>Salary</th>
                <th>Experience</th>
                <th>Description</th>
                <th>Created At</th>
            </tr>
        </thead>
        <tbody>
            <% for (JobPosted job : jobs) { %>
            <tr>
                <td><%= job.getJobId() %></td>
                <td><%= job.getJobTitle() %></td>
                <td><%= job.getCompanyTitle() %></td>
                <td><%= job.getLocation() %></td>
                <td><%= job.getJobType() %></td>
                <td><%= job.getSalary() %></td>
                <td><%= job.getRequiredExperience() %></td>
                <td><%= job.getJobDescription() %></td>
                <td><%= job.getCreatedAt() %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>
</body>
</html>
