<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession"%>
<%@ page session="true"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Create Post | Recruiter</title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<!-- Bootstrap & Icons -->
<link rel="stylesheet"
	href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">

<style>
body.create-post-page {
	background-color: #f3f2ef;
	font-family: 'Segoe UI', sans-serif;
}

.navbar {
	padding: 10px 20px;
}

.navbar-brand {
	font-weight: bold;
	color: #0073b1 !important;
}

.navbar-nav .nav-link {
	color: #555;
	font-weight: 500;
}

.navbar-nav .nav-link i {
	font-size: 1.4rem;
}

.navbar-nav .nav-link:hover {
	color: #0073b1;
}

.post-form {
	background-color: #fff;
	padding: 25px;
	border-radius: 12px;
	box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.post-form textarea {
	height: 150px;
	resize: vertical;
}

.post-form button {
	background-color: #0073b1;
	color: white;
}

.post-form button:hover {
	background-color: #005f8e;
}

.message-box {
	color: green;
	font-weight: bold;
	margin-bottom: 15px;
}
</style>
</head>
<body class="create-post-page">

	<!-- Navbar -->
	<nav
		class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
		<a class="navbar-brand" href="recruiter_dashboard.jsp">JobFinder</a>
		<ul class="navbar-nav ml-auto">
			<li class="nav-item mx-2"><a class="nav-link"
				href="recruiter_dashboard.jsp"><i class="bi bi-house-door-fill"></i><br>
				<small>Home</small></a></li>
			<li class="nav-item mx-2"><a class="nav-link active"
				href="create_post.jsp"><i class="bi bi-plus-square-fill"></i><br>
				<small>Post</small></a></li>
			<li class="nav-item mx-2 dropdown"><a
				class="nav-link dropdown-toggle" href="#" id="navbarDropdown"
				role="button" data-toggle="dropdown"> <i
					class="bi bi-person-circle"></i><br>
				<small>Me</small>
			</a>
				<div class="dropdown-menu dropdown-menu-right">
					<a class="dropdown-item" href="#">Profile</a> <a
						class="dropdown-item" href="#">Settings</a>
					<div class="dropdown-divider"></div>
					<a class="dropdown-item" href="RecruiterLogout.jsp">Logout</a>
				</div></li>
		</ul>
	</nav>

	<!-- Create Post Form -->
	<div class="container mt-4 mb-5">
		<div class="row justify-content-center">
			<div class="col-md-8">
				<div class="post-form">
					<h4 class="mb-4">Create a New Post</h4>

					<%-- Show session message if available --%>
					<%
					String message = (String) session.getAttribute("message");
					if (message != null) {
					%>
					<div class="message-box alert alert-info"><%=message%></div>
					<%
					session.removeAttribute("message");
					}
					%>

					<form action="RecruiterController" method="post"
						enctype="multipart/form-data">
						<input type="hidden" name="action" value="submitPost">
						<!-- Post Content -->
						<div class="form-group">
							<label for="postContent">Your Post</label>
							<textarea id="postContent" class="form-control"
								name="postContent" placeholder="What's on your mind?" required></textarea>
						</div>

						<!-- Image Upload -->
						<div class="form-group">
							<label for="fileUpload">Attach an image (optional)</label> <input
								type="file" class="form-control-file" name="postImage"
								id="fileUpload" accept="image/*">
						</div>

						<!-- Submit Button -->
						<div class="text-center">
							<button type="submit" class="btn btn-primary px-4">Post</button>
						</div>
					</form>

				</div>
			</div>
		</div>
	</div>

	<!-- Bootstrap JS -->
	<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
