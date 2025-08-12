<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Create Job - JobPortal</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet" />

<!-- Google Fonts -->
<link
	href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap"
	rel="stylesheet" />

<style>
body {
	font-family: 'Inter', sans-serif;
	background-color: #f5f7fb;
}

.job-form-container {
	max-width: 800px;
	margin: 4rem auto;
	padding: 2.5rem;
	background-color: #ffffff;
	border-radius: 12px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
}

.form-header {
	font-size: 1.8rem;
	font-weight: 600;
	margin-bottom: 2rem;
	color: #0a66c2;
}

.form-label {
	font-weight: 600;
}

.btn-post {
	background-color: #0a66c2;
	color: white;
	font-weight: 600;
	border-radius: 50px;
	padding: 0.6rem 1.8rem;
}

.btn-post:hover {
	background-color: #004182;
}
</style>
</head>
<body>
	<div class="container job-form-container">
		<div class="form-header text-center">Create New Job Posting</div>
		<form action="RecruiterController" method="post">
			<input type="hidden" name="action" value="addJob"> <input
				type="hidden" name="recruiter_id" value="1">
			<div class="mb-3">
				<label for="jobTitle" class="form-label">Job Title</label> <input
					type="text" class="form-control" id="jobTitle" name="job_title"
					required>
			</div>
			<div class="mb-3">
				<label for="company" class="form-label">Company Name</label> <input
					type="text" class="form-control" id="company" name="company"
					required>
			</div>
			<div class="mb-3">
				<label for="location" class="form-label">Location</label> <input
					type="text" class="form-control" id="location" name="location"
					required>
			</div>
			<div class="mb-3">
				<label for="type" class="form-label">Job Type</label> <select
					class="form-select" id="type" name="jobType" required>
					<option selected disabled>Select Job Type</option>
					<option value="Full-Time">Full-Time</option>
					<option value="Part-Time">Part-Time</option>
					<option value="Internship">Internship</option>
					<option value="Remote">Remote</option>
					<option value="Contract">Contract</option>
				</select>
			</div>
			<div class="mb-3">
				<label for="salary" class="form-label">Salary (per annum)</label> <input
					type="number" class="form-control" id="salary" name="salary"
					required>
			</div>
			<div class="mb-3">
				<label for="experience" class="form-label">Required
					Experience (in years)</label> <input type="number" class="form-control"
					id="experience" name="experience" required>
			</div>
			<div class="mb-3">
				<label for="description" class="form-label">Job Description</label>
				<textarea class="form-control" id="description" name="description"
					rows="5" required></textarea>
			</div>
			<div class="text-center">
				<button type="submit" class="btn btn-post">Post Job</button>
			</div>
		</form>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
