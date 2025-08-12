<%@ page import="java.sql.*" %>
<%@ page import="talentsync.connectionprovider.ConnectionProvider" %>
<html>
<head>
    <title>Interview Schedule</title>
    <style>
        table {
            border-collapse: collapse;
            width: 80%;
            margin: 20px auto;
            background: #fff;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }
        th {
            background-color: #2E86C1;
            color: white;
        }
        tr:hover {
            background-color: #f2f2f2;
        }
        h2 {
            text-align: center;
        }
    </style>
</head>
<body>

<h2>Interview Schedule</h2>

<table>
    <tr>
        <th>Candidate ID</th>
        <th>Interview ID</th>
        <th>Candidate Name</th>
        <th>Applied For</th>
        <th>Date</th>
        <th>Time</th>
        <th>Status</th>
    </tr>

    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            conn = ConnectionProvider.getConnection(); // using your connection class
            stmt = conn.createStatement();
            rs = stmt.executeQuery("SELECT * FROM interview_schedule");

            while (rs.next()) {
    %>
    <tr>
        <td><%= rs.getInt("candidate_id") %></td>
        <td><%= rs.getInt("interview_id") %></td>
        <td><%= rs.getString("candidate_name") %></td>
        <td><%= rs.getString("applied_for") %></td>
        <td><%= rs.getDate("date") %></td>
        <td><%= rs.getTime("time") %></td>
        <td><%= rs.getString("status") %></td>
    </tr>
    <%
            }
        } catch (Exception e) {
            out.println("<tr><td colspan='7' style='color:red;'>Error loading interviews</td></tr>");
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    %>
</table>

</body>
</html>
