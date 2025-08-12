<%@ page import="java.sql.*, java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Recruiter Job Posted</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background-color: #f3f2ef;
            font-family: 'Segoe UI', sans-serif;
        }
        .container {
            margin-top: 50px;
        }
        .table th {
            background-color: #0a66c2;
            color: white;
        }
        .table-striped tbody tr:nth-of-type(odd) {
            background-color: #eef3f8;
        }
        .btn-view {
            background-color: #0a66c2;
            color: white;
            font-size: 0.85rem;
        }
        .btn-view:hover {
            background-color: #004182;
        }
        .btn-delete {
            background-color: #dc3545;
            color: white;
            font-size: 0.85rem;
        }
        .btn-delete:hover {
            background-color: #bb2d3b;
        }
    </style>
</head>
<body>
<div class="container">
    <h2 class="text-center text-primary mb-4">All Job Posts</h2>
    <div class="table-responsive">
        <table class="table table-striped table-hover text-center">
            <thead>
                <tr>
                    <th>Job Title</th>
                    <th>Company</th>
                    <th>Location</th>
                    <th>Type</th>
                    <th>Salary</th>
                    <th>Experience (Yrs)</th>
                    <th>Description</th>
                    <th>Posted On</th>
                    <th colspan="2">Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        Class.forName("org.postgresql.Driver");
                        Connection conn = DriverManager.getConnection(
                            "jdbc:postgresql://localhost:5432/talentsync", "postgres", "password");

                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery("SELECT * FROM job_posted ORDER BY created_at DESC");

                        boolean found = false;
                        while (rs.next()) {
                            found = true;
                %>
                <tr>
                    <td><%= rs.getString("job_title") %></td>
                    <td><%= rs.getString("company_title") %></td>
                    <td><%= rs.getString("location") %></td>
                    <td><%= rs.getString("job_type") %></td>
                    <td><%= rs.getString("salary") %></td>
                    <td><%= rs.getString("required_experience") %></td>
                    <td><%= rs.getString("job_description") %></td>
                    <td><%= rs.getTimestamp("created_at") %></td>
                    <td>
                        <a href="RecruiterController?action=viewJob&jobId=<%= rs.getInt("job_id") %>"
                           class="btn btn-view btn-sm">View</a>
                    </td>
                    <td>
                        <a href="RecruiterController?action=deleteJob&jobId=<%= rs.getInt("job_id") %>"
                           class="btn btn-delete btn-sm"
                           onclick="return confirm('Are you sure you want to delete this job?');">Delete</a>
                    </td>
                </tr>
                <%
                        }
                        if (!found) {
                %>
                <tr>
                    <td colspan="10" class="text-danger">No jobs posted yet.</td>
                </tr>
                <%
                        }
                        rs.close();
                        stmt.close();
                        conn.close();
                    } catch (Exception e) {
                %>
                <tr>
                    <td colspan="10" class="text-danger">Error: <%= e.getMessage() %></td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>
