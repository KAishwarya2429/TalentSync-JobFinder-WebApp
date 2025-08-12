<%@ page import="talentsync.entities.certificate" %> <!-- Import the Certificate entity -->
<%
    certificate cert = (certificate) request.getAttribute("certificate"); // Set in controller if updating
    boolean isUpdate = (cert != null);

    Integer profileId = (Integer) session.getAttribute("profile_id");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title><%= isUpdate ? "Update" : "Add" %> Certificate</title>
    <link href="css/style.css" rel="stylesheet" />
    <style type="text/css">
    body#certificate-page {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.certificate-container {
    background-color: #ffffff;
    padding: 40px;
    border-radius: 12px;
    box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
    width: 100%;
    max-width: 500px;
}

.certificate-header {
    text-align: center;
    margin-bottom: 30px;
    color: #00796b;
    font-size: 24px;
    font-weight: 600;
}

.certificate-form {
    display: flex;
    flex-direction: column;
}

.form-label {
    margin-bottom: 8px;
    font-weight: 500;
    color: #333;
}

.form-input {
    padding: 10px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 6px;
    font-size: 14px;
}

.form-input:focus {
    border-color: #00796b;
    outline: none;
    box-shadow: 0 0 5px rgba(0, 121, 107, 0.5);
}

.submit-btn {
    padding: 12px;
    background-color: #00796b;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
    transition: background-color 0.3s;
}

.submit-btn:hover {
    background-color: #004d40;
}
    
    </style>
</head>
<body id="certificate-page">
    <div class="certificate-container">
        <h2 class="certificate-header"><%= isUpdate ? "Update" : "Add" %> Certificate Details</h2>

        <% String message = (String) session.getAttribute("message");
           if (message != null) {
        %>
            <div class="message"><%= message %></div>
        <%
                session.removeAttribute("message");
           }
        %>

        <form action="UserController" method="POST" class="certificate-form">
            <label for="certificate" class="form-label">Certificate Name:</label>
            <input type="text" id="certificate" name="certificate" class="form-input"
                   value="<%= isUpdate ? cert.getCertificate() : "" %>" required />

            <label for="duration" class="form-label">Duration (in months or years):</label>
            <input type="text" id="duration" name="duration" class="form-input"
                   value="<%= isUpdate ? cert.getDuration() : "" %>" required />

            <label for="certificatelink" class="form-label">Certificate Link:</label>
            <input type="url" id="certificatelink" name="certificatelink" class="form-input"
                   value="<%= isUpdate ? cert.getCertificateLink() : "" %>" placeholder="Enter certificate URL" required />

            <input type="hidden" name="action" value="applyCertificate" />

             <input type="hidden" name="profileId" value="1" />   

            <input type="submit" value="<%= isUpdate ? "Update" : "Submit" %> Certificate Details" class="submit-btn" />
        </form>
    </div>
</body>
</html>
