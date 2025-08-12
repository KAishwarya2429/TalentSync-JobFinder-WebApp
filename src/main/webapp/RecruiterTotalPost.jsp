<%@ page import="java.sql.*" %>
<%@ page import="talentsync.connectionprovider.ConnectionProvider" %>

<div class="recent-activities mt-4">
    <h5>Recent Recruiter Posts</h5>
    <ul>
    <%
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;

        try {
            conn = ConnectionProvider.getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery("SELECT content, image_path, created_at FROM recruiter_post ORDER BY created_at DESC");

            while (rs.next()) {
                String content = rs.getString("content");
                String imagePath = rs.getString("image_path");
                String createdAt = rs.getString("created_at");
    %>
                <li style="margin-bottom: 20px;">
                    <div><strong>Posted on:</strong> <%= createdAt %></div>
                    <div><%= content %></div>
                    <% if (imagePath != null && !imagePath.trim().isEmpty()) { %>
                        <div>
                            <img src="<%= imagePath %>" alt="Post Image" style="max-width: 300px; border-radius: 8px; margin-top: 5px;">
                        </div>
                    <% } %>
                </li>
    <%
            }
        } catch (Exception e) {
            out.println("<li style='color:red;'>Error loading recruiter posts</li>");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (stmt != null) stmt.close(); } catch (Exception ignored) {}
            try { if (conn != null) conn.close(); } catch (Exception ignored) {}
        }
    %>
    </ul>
</div>
