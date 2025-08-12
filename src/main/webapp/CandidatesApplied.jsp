<%@ page import="java.sql.*" %>
<%@ page import="talentsync.connectionprovider.ConnectionProvider" %>

<table class="table table-bordered table-striped">
    <thead>
        <tr>
            <th>ID</th>
            <th>Recruiter ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Applied For</th>
            <th>Resume</th>
            <th>Action</th>
            <th>Applied At</th>
        </tr>
    </thead>
    <tbody>
        <%
            try (Connection conn = ConnectionProvider.getConnection();
                 Statement stmt = conn.createStatement();
                 ResultSet rs = stmt.executeQuery("SELECT * FROM candidates")) {

                while (rs.next()) {
        %>
                    <tr>
                        <td><%= rs.getInt("candidate_id") %></td>
                        <td><%= rs.getInt("recruiter_id") %></td>
                        <td><%= rs.getString("candidate_name") %></td>
                        <td><%= rs.getString("email") %></td>
                        <td><%= rs.getString("applied_for") %></td>
                        <td>
                            <a href="<%= rs.getString("resume") %>" target="_blank">View Resume</a>
                        </td>
                        <td><%= rs.getString("action") %></td>
                        <td><%= rs.getTimestamp("applied_at") %></td>
                    </tr>
        <%
                }
            } catch (Exception e) {
                out.println("<tr><td colspan='8' style='color:red;'>Error loading candidates</td></tr>");
                e.printStackTrace();
            }
        %>
    </tbody>
</table>
