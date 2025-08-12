<%@ page import="java.sql.*" %>
<%@ page import="talentsync.connectionprovider.ConnectionProvider" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin - Candidates</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h2 class="mb-4">All Candidates</h2>
    <table class="table table-bordered table-striped">
        <thead class="table-primary">
            <tr>
                <th>ID</th>
                <th>Recruiter ID</th>
                <th>Candidate Name</th>
                <th>Email</th>
                <th>Applied For</th>
                <th>Resume</th>
                <th>Action</th>
                <th>Applied At</th>
            </tr>
        </thead>
        <tbody>
            <%
                Connection conn = null;
                Statement stmt = null;
                ResultSet rs = null;

                try {
                    conn = ConnectionProvider.getConnection();
                    stmt = conn.createStatement();
                    rs = stmt.executeQuery("SELECT * FROM candidates");

                    while (rs.next()) {
            %>
                        <tr>
                            <td><%= rs.getInt("candidate_id") %></td>
                            <td><%= rs.getInt("recruiter_id") %></td>
                            <td><%= rs.getString("candidate_name") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("applied_for") %></td>
                            <td>
                                <a href="<%= rs.getString("resume") %>" target="_blank" class="btn btn-sm btn-outline-primary">
                                    View Resume
                                </a>
                            </td>
                            <td><%= rs.getString("action") %></td>
                            <td><%= rs.getTimestamp("applied_at") %></td>
                        </tr>
            <%
                    }
                } catch (Exception e) {
                    out.println("<tr><td colspan='8' class='text-danger'>Error loading candidates</td></tr>");
                    e.printStackTrace();
                } finally {
                    try { if (rs != null) rs.close(); } catch (Exception ignored) {}
                    try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
                    try { if (conn != null) conn.close(); } catch (Exception ignored) {}
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
