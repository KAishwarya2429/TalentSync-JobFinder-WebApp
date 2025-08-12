<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>New Messages</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<style>
body {
	background-color: #f4f6f9;
	font-family: 'Segoe UI', sans-serif;
}

.container {
	margin-top: 50px;
}

.card {
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}

.message-item {
	border-bottom: 1px solid #e9ecef;
	padding: 15px 10px;
}

.message-item:last-child {
	border-bottom: none;
}

.sender {
	font-weight: 600;
	font-size: 1rem;
	color: #0a66c2;
}

.time {
	font-size: 0.85rem;
	color: #888;
}

.message-preview {
	margin-top: 5px;
	color: #444;
}

.btn-reply, .btn-delete {
	font-size: 0.85rem;
}

.btn-reply {
	background-color: #0a66c2;
	color: white;
}

.btn-reply:hover {
	background-color: #004182;
}

.btn-delete {
	background-color: #dc3545;
	color: white;
}

.btn-delete:hover {
	background-color: #b02a37;
}
</style>
</head>
<body>

	<div class="container">
		<h2 class="text-center text-primary mb-4">New Messages</h2>
		<div class="card p-4">
			<div
				class="message-item d-flex justify-content-between align-items-start">
				<div>
					<div class="sender">Aishwarya Joshi</div>
					<div class="time">2 hours ago</div>
					<div class="message-preview">Hello Sir, I am interested in
						the Backend Developer role. Please let me know if...</div>
				</div>
				<div class="text-end">
					<button class="btn btn-reply btn-sm me-2">Reply</button>
					<button class="btn btn-delete btn-sm">Delete</button>
				</div>
			</div>
			<div
				class="message-item d-flex justify-content-between align-items-start">
				<div>
					<div class="sender">Rohit Mehta</div>
					<div class="time">5 hours ago</div>
					<div class="message-preview">Can we schedule a call to
						discuss the interview process?</div>
				</div>
				<div class="text-end">
					<button class="btn btn-reply btn-sm me-2">Reply</button>
					<button class="btn btn-delete btn-sm">Delete</button>
				</div>
			</div>
			<div
				class="message-item d-flex justify-content-between align-items-start">
				<div>
					<div class="sender">Sneha Sharma</div>
					<div class="time">1 day ago</div>
					<div class="message-preview">Thank you for considering my
						profile. I'm excited about the opportunity...</div>
				</div>
				<div class="text-end">
					<button class="btn btn-reply btn-sm me-2">Reply</button>
					<button class="btn btn-delete btn-sm">Delete</button>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
