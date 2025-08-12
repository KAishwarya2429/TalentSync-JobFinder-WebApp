<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.Connection"%>
<%@page import="talentsync.connectionprovider.ConnectionProvider"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>User Profile | TalentSync</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css"
	rel="stylesheet" />
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #fff;
	color: #333;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.profile-container {
	max-width: 700px;
	margin: 2rem 2rem; /* top and left margin */
	padding: 2rem;
	background-color: #f9f9f9;
	box-shadow: 0 0 15px rgba(0, 0, 0, 0.05);
	border-radius: 8px;
	text-align: left;
}

.profile-picture {
	width: 120px;
	height: 120px;
	border-radius: 50%;
	object-fit: cover;
	border: 3px solid #0A66C2;
	margin-bottom: 1rem;
}
/* Navbar brand */
.navbar-brand {
	font-family: 'Montserrat', sans-serif;
	font-weight: 700;
	font-size: 32px;
	color: #0A66C2;
	letter-spacing: 1px;
	transition: color 0.3s ease;
	user-select: none;
}

.navbar-brand:hover {
	color: #084d9e;
	text-decoration: none;
}

/* Search input */
.form-control:focus {
	box-shadow: 0 0 6px rgba(10, 102, 194, 0.5);
	border-color: #0A66C2;
	outline: none;
}

/* Nav links style */
.nav-link {
	color: #444 !important;
	font-weight: 600;
	font-size: 0.9rem;
	transition: color 0.3s ease;
	user-select: none;
}

.nav-link:hover {
	color: #0A66C2 !important;
	text-decoration: none;
}

/* Icon size and spacing */
.nav-link i {
	font-size: 1.5rem;
	margin-bottom: 4px;
	line-height: 1;
}

/* Profile image styling */
.nav-link img {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	border: 2px solid #0A66C2;
	object-fit: cover;
	margin-bottom: 4px;
}

/* Dropdown menu styling */
.dropdown-menu {
	min-width: 160px;
	font-size: 0.9rem;
}

/* Me Dropdown Profile Picture */
.me-profile-pic {
	width: 30px;
	height: 30px;
	border-radius: 50%;
	object-fit: cover;
	border: 2px solid #0A66C2;
	margin-bottom: 2px;
}

/* Me Label */
.me-label {
	font-size: 12px;
	color: #444;
	font-weight: 500;
	margin-top: -4px;
}

/* Me Dropdown Items */
.dropdown-menu {
	border-radius: 8px;
	padding: 0.5rem 0;
	min-width: 180px;
}

.dropdown-item {
	font-size: 14px;
	padding: 0.5rem 1rem;
	transition: background 0.2s ease;
}

.dropdown-item:hover {
	background-color: #f3f2ef;
}

.dropdown-divider {
	margin: 0.3rem 0;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg sticky-top"
		style="background-color: #fff; box-shadow: 0 2px 4px rgb(0 0 0/ 0.1);">
		<div class="container-fluid">
			<a class="navbar-brand d-flex align-items-center" href="#">
				TalentSync </a>
			<form class="d-none d-md-flex flex-grow-1 mx-4" role="search"
				style="max-width: 600px;">
				<div class="input-group w-100">
					<span class="input-group-text bg-white border border-end-0"
						id="search-icon" style="color: #0A66C2;"> <i
						class="bi bi-search" style="font-size: 1.2rem;"></i>
					</span> <input type="search" class="form-control border-start-0"
						placeholder="Search for jobs, people..." aria-label="Search"
						aria-describedby="search-icon"
						style="border-radius: 20px; height: 40px; font-size: 0.9rem;" />
				</div>
			</form>
			<ul class="navbar-nav ms-auto d-flex align-items-center gap-4"
				style="font-size: 0.9rem; font-weight: 600; color: #444;">

				<li class="nav-item text-center"><a
					class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary"
					href="Home.jsp" style="color: inherit;"> <i
						class="bi bi-house-door-fill"></i> <span>Home</span>
				</a></li>

				<li class="nav-item text-center"><a
					class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary"
					href="Mynetwork.jsp" style="color: inherit;"> <i
						class="bi bi-people-fill"></i> <span>My Network</span>
				</a></li>

				<li class="nav-item text-center"><a
					class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary"
					href="Myjobs.jsp" style="color: inherit;"> <i
						class="bi bi-briefcase-fill"></i> <span>Jobs</span>
				</a></li>

				<li class="nav-item text-center"><a
					class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary"
					href="Messaging.jsp" style="color: inherit;"> <i
						class="bi bi-chat-dots-fill"></i> <span>Messaging</span>
				</a></li>

				<li class="nav-item text-center"><a
					class="nav-link d-flex flex-column align-items-center text-decoration-none text-secondary"
					href="Notifications.jsp" style="color: inherit;"> <i
						class="bi bi-bell-fill"></i> <span>Notifications</span>
				</a></li>
				<li class="nav-item dropdown me-menu"><a
					class="nav-link dropdown-toggle d-flex flex-column align-items-center"
					href="#" role="button" data-bs-toggle="dropdown"
					aria-expanded="false"> <img src="uploads/aishuprofile1.jpg"
						alt="Me" class="me-profile-pic" /> <span class="me-label">Me</span>
				</a>
					<ul class="dropdown-menu dropdown-menu-end text-center shadow-sm">
						<li><a class="dropdown-item" href="Profile.jsp">View
								Profile</a></li>
						<li><a class="dropdown-item" href="Settings.jsp">Settings</a></li>
						<li><hr class="dropdown-divider" /></li>
						<li><a class="dropdown-item text-danger" href="Logout.jsp">Logout</a></li>
					</ul></li>

			</ul>
		</div>
	</nav>


	<div class="profile-container text-center">

		<c:choose>
			<c:when test="${not empty sessionScope.profile}">
				<c:set var="profile" value="${sessionScope.profile}" />

				<img
					src="${pageContext.request.contextPath}/${profile.profilePicture}"
					alt="Profile Picture" class="profile-picture"
					onerror="this.onerror=null;this.src='default-profile.png';" />

				<h2>
					Welcome,
					<c:out value="${profile.firstName}" />
					<c:out value="${profile.lastName}" />
					!
				</h2>

				<p>
					<strong>Email:</strong>
					<c:out value="${profile.email}" />
				</p>
				<p>
					<strong>Phone:</strong>
					<c:out value="${profile.phone}" />
				</p>
				<p>
					<strong>Address:</strong>
					<c:choose>
						<c:when test="${not empty profile.address}">
							<c:out value="${profile.address}" />
						</c:when>
						<c:otherwise>
            Not provided
          </c:otherwise>
					</c:choose>
				</p>
				<p>
					<strong>Education:</strong>
					<c:choose>
						<c:when test="${not empty profile.education}">
							<c:out value="${profile.education}" />
						</c:when>
						<c:otherwise>
            Not provided
          </c:otherwise>
					</c:choose>
				</p>
				<p>
					<strong>Work Experience:</strong>
					<c:choose>
						<c:when test="${profile.workExperience != null}">
							<c:out value="${profile.workExperience}" /> years
          </c:when>
						<c:otherwise>
            Not provided
          </c:otherwise>
					</c:choose>
				</p>
				<p>
					<strong>Skills:</strong>
					<c:choose>
						<c:when test="${not empty profile.skills}">
							<c:out value="${profile.skills}" />
						</c:when>
						<c:otherwise>
            Not provided
          </c:otherwise>
					</c:choose>
				</p>

				<p>
					<strong>Resume:</strong>
					<c:choose>
						<c:when test="${not empty profile.resume}">
							<a href="${pageContext.request.contextPath}/${profile.resume}"
								target="_blank" rel="noopener noreferrer">View Resume</a>
						</c:when>
						<c:otherwise>
            Not uploaded
          </c:otherwise>
					</c:choose>
				</p>

			</c:when>
			<c:otherwise>
				<p class="text-danger">Profile data not available. Please login
					or complete your profile.</p>
			</c:otherwise>
		</c:choose>

	</div>

	<div class="container mt-4">
		<div class="row">
			<c:choose>
				<c:when test="${not empty jobList}">
					<c:forEach var="job" items="${jobList}">
						<div class="col-md-6 mb-4">
							<div
								class="profile-container p-4 text-center bg-white rounded shadow">
								<h4 class="text-primary mb-3">
									<c:out value="${job.jobTitle}" />
								</h4>
								<p>
									<strong>Company:</strong>
									<c:out value="${job.companyTitle}" />
								</p>
								<p>
									<strong>Location:</strong>
									<c:out value="${job.location}" />
								</p>
								<p>
									<strong>Type:</strong>
									<c:out value="${job.jobType}" />
								</p>
								<p>
									<strong>Salary:</strong> ₹
									<c:out value="${job.salary}" />
									per annum
								</p>
								<p>
									<strong>Experience:</strong>
									<c:out value="${job.requiredExperience}" />
									years
								</p>
								<p>
									<strong>Description:</strong>
									<c:out value="${job.jobDescription}" />
								</p>
							</div>
						</div>
					</c:forEach>
				</c:when>
				<c:otherwise>
					<div class="col-12 text-center">
						<div class="container mt-4">
							<div class="row">

								<!-- Left Column: Profile Section -->
								<div class="col-lg-4 mb-4">
									<div class="profile-container text-center">
										<%-- Your profile display code here (the existing <c:choose> block) --%>
									</div>
								</div>

								<!-- Right Column: Posts Feed -->
								<div class="col-lg-8">

									<!-- Recruiter Posts -->
									<div class="recent-activities">
										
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
										<div class="card mb-4 shadow-sm" style="border-radius: 10px;">
											<div class="card-body">
												<div class="d-flex align-items-center mb-3">
													<img src="assets/default-recruiter.png" alt="Recruiter"
														style="width: 48px; height: 48px; border-radius: 50%; object-fit: cover; margin-right: 10px;">
													<div>
														<h6 class="mb-0 fw-bold">Recruiter Name</h6>
														<small class="text-muted">Posted on <%=createdAt%></small>
													</div>
												</div>
												<p class="mb-3"><%=content%></p>
												<%
												if (imagePath != null && !imagePath.trim().isEmpty()) {
												%>
												<img src="<%=imagePath%>" alt="Post Image"
													class="img-fluid rounded mb-3"
													style="max-height: 350px; object-fit: cover;">
												<%
												}
												%>
												<div
													class="d-flex justify-content-between text-muted border-top pt-3">
													<a href="#" class="text-decoration-none text-muted"><i
														class="bi bi-hand-thumbs-up"></i> Like</a> <a href="#"
														class="text-decoration-none text-muted"><i
														class="bi bi-chat"></i> Comment</a> <a href="#"
														class="text-decoration-none text-muted"><i
														class="bi bi-share"></i> Share</a>
												</div>
											</div>
										</div>
										<%
										}
										} catch (Exception e) {
										out.println("<div class='alert alert-danger'>Error loading recruiter posts</div>");
										e.printStackTrace();
										} finally {
										try {
										if (rs != null)
											rs.close();
										} catch (Exception ignored) {
										}
										try {
										if (stmt != null)
											stmt.close();
										} catch (Exception ignored) {
										}
										try {
										if (conn != null)
											conn.close();
										} catch (Exception ignored) {
										}
										}
										%>
									</div>
								</div>

							</div>
						</div>

					</div>
				</c:otherwise>
			</c:choose>
		</div>
	</div>


	<!-- Bootstrap JS (Dropdowns require it) -->
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>