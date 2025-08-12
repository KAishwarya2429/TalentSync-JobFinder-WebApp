<%@ page import="talentsync.entities.JobPosted" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>View Job Details</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-5">
    <h2 class="text-center text-primary mb-4">Job Details</h2>
    <%
        JobPosted job = (JobPosted) request.getAttribute("job");
        if (job != null) {
    %>
    <table class="table table-bordered">
        <tr><th>Job Title</th><td><%= job.getJobTitle() %></td></tr>
        <tr><th>Company</th><td><%= job.getCompanyTitle() %></td></tr>
        <tr><th>Location</th><td><%= job.getLocation() %></td></tr>
        <tr><th>Job Type</th><td><%= job.getJobType() %></td></tr>
        <tr><th>Salary</th><td><%= job.getSalary() %></td></tr>
        <tr><th>Experience</th><td><%= job.getRequiredExperience() %> years</td></tr>
        <tr><th>Description</th><td><%= job.getJobDescription() %></td></tr>
        <tr><th>Posted On</th><td><%= job.getCreatedAt() %></td></tr>
    </table>
    <a href="RecruiterJobPosted.jsp" class="btn btn-secondary">Back to Job List</a>
    <%
        } else {
    %>
    <p class="text-danger">Job not found.</p>
    <%
        }
    %>
</div>
</body>
</html>
