<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Interview Schedule</title>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
<style>
body {
	background-color: #f4f6f8;
	font-family: 'Segoe UI', sans-serif;
}

.container {
	margin-top: 50px;
}

.card {
	border-radius: 10px;
	border: none;
	box-shadow: 0px 4px 12px rgba(0, 0, 0, 0.05);
}

.table th {
	background-color: #0a66c2;
	color: white;
}

.btn-view {
	background-color: #0a66c2;
	color: white;
	border: none;
}

.btn-view:hover {
	background-color: #004182;
}

.status-upcoming {
	color: #0a66c2;
	font-weight: 500;
}

.status-completed {
	color: green;
	font-weight: 500;
}

.status-cancelled {
	color: red;
	font-weight: 500;
}
</style>
</head>
<body>

	<div class="container">
		<h2 class="text-center text-primary mb-4">Interview Schedule</h2>

		<div class="card p-4">
			<table class="table table-striped table-hover">
				<thead>
					<tr>
						<th>Candidate</th>
						<th>Job Role</th>
						<th>Date</th>
						<th>Time</th>
						<th>Status</th>
						<th>Action</th>
					</tr>
				</thead>
				<tbody>
					<tr>
						<td>Aryan Gupta</td>
						<td>Backend Developer</td>
						<td>2025-05-20</td>
						<td>10:00 AM</td>
						<td class="status-upcoming">Upcoming</td>
						<td><button class="btn btn-view btn-sm">View Details</button></td>
					</tr>
					<tr>
						<td>Riya Desai</td>
						<td>UI/UX Designer</td>
						<td>2025-05-18</td>
						<td>03:00 PM</td>
						<td class="status-completed">Completed</td>
						<td><button class="btn btn-view btn-sm">View
								Feedback</button></td>
					</tr>
					<tr>
						<td>Karan Patel</td>
						<td>DevOps Engineer</td>
						<td>2025-05-17</td>
						<td>11:00 AM</td>
						<td class="status-cancelled">Cancelled</td>
						<td><button class="btn btn-view btn-sm">Reschedule</button></td>
					</tr>
				</tbody>
			</table>
		</div>
	</div>
</body>
</html>
