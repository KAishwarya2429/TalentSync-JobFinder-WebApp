<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Careers | TalentSync - Find Your Dream Job</title>
    <!-- Bootstrap CSS -->
    <link rel="stylesheet"
        href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />
    <!-- FontAwesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f4f7fc;
            color: #222;
        }

        /* Navbar */
        .navbar {
            background-color: #0a66c2;
        }

        .navbar-brand,
        .nav-link {
            color: #fff !important;
            font-weight: 600;
        }

        /* Hero Banner */
        .hero-section {
            background: linear-gradient(90deg, #0a66c2 0%, #004182 100%);
            color: white;
            padding: 100px 0 60px;
            text-align: center;
        }

        .hero-section h1 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 15px;
        }

        .hero-section p {
            font-weight: 300;
            font-size: 1.25rem;
            margin-bottom: 40px;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
        }

        /* Search bar */
        .job-search-bar {
            max-width: 700px;
            margin: 0 auto;
            display: flex;
            gap: 10px;
        }

        .job-search-bar input[type="text"],
        .job-search-bar select {
            flex: 1;
            border-radius: 50px;
            border: none;
            padding: 12px 20px;
            font-size: 1rem;
        }

        .job-search-bar button {
            background-color: #ffd700;
            border: none;
            border-radius: 50px;
            padding: 12px 30px;
            font-weight: 700;
            color: #0a66c2;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .job-search-bar button:hover {
            background-color: #e6c200;
        }

        /* Main content */
        .content-section {
            padding: 50px 15px;
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            gap: 40px;
        }

        /* Filters sidebar */
        .filters-sidebar {
            flex: 0 0 250px;
            background: #fff;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 2px 12px rgb(0 0 0 / 0.08);
            height: fit-content;
        }

        .filters-sidebar h4 {
            font-weight: 700;
            margin-bottom: 20px;
            color: #0a66c2;
        }

        .filters-sidebar label {
            display: block;
            margin-bottom: 10px;
            cursor: pointer;
            font-weight: 500;
            color: #444;
        }

        /* Jobs list */
        .jobs-list {
            flex: 1;
        }

        .job-card {
            background: #fff;
            padding: 20px 30px;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgb(0 0 0 / 0.05);
            margin-bottom: 25px;
            transition: box-shadow 0.3s ease, transform 0.3s ease;
            cursor: pointer;
        }

        .job-card:hover {
            box-shadow: 0 8px 24px rgb(0 0 0 / 0.12);
            transform: translateY(-6px);
        }

        .job-card h5 {
            font-weight: 700;
            color: #0a66c2;
            margin-bottom: 5px;
        }

        .job-card .company {
            font-weight: 600;
            color: #555;
            margin-bottom: 8px;
        }

        .job-card .location,
        .job-card .type,
        .job-card .salary {
            font-size: 0.9rem;
            color: #777;
            margin-right: 15px;
        }

        .job-card .description {
            margin-top: 10px;
            color: #444;
            font-size: 0.95rem;
            line-height: 1.4;
            max-height: 3.5em; /* approx 2 lines */
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .job-card .apply-btn {
            margin-top: 15px;
            background-color: #0a66c2;
            color: white;
            padding: 8px 20px;
            border-radius: 50px;
            font-weight: 700;
            border: none;
            transition: background-color 0.3s ease;
            cursor: pointer;
        }

        .job-card .apply-btn:hover {
            background-color: #004182;
        }

        /* Responsive */
        @media (max-width: 991px) {
            .content-section {
                flex-direction: column;
            }

            .filters-sidebar {
                width: 100%;
                margin-bottom: 40px;
            }
        }

        @media (max-width: 576px) {
            .hero-section h1 {
                font-size: 2rem;
            }

            .job-search-bar {
                flex-direction: column;
            }

            .job-search-bar input[type="text"],
            .job-search-bar select,
            .job-search-bar button {
                width: 100%;
                border-radius: 50px;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg sticky-top">
        <div class="container">
            <a class="navbar-brand" href="#">TalentSync</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse"
                data-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false"
                aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"><i class="fas fa-bars" style="color:#fff;"></i></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ml-auto">
                    <li class="nav-item"><a class="nav-link" href="#">Home</a></li>
                    <li class="nav-item active"><a class="nav-link" href="#">Careers</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Jobs</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Messages</a></li>
                    <li class="nav-item"><a class="nav-link" href="#">Profile</a></li>
                </ul>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <h1>Find Your Dream Job Today</h1>
            <p>Search thousands of jobs and apply to the ones that match your skills & ambitions.</p>
            <form class="job-search-bar" action="#" method="get">
                <input type="text" name="keyword" placeholder="Job title, keywords, or company" />
                <select name="location">
                    <option value="">Select Location</option>
                    <option>New York, USA</option>
                    <option>London, UK</option>
                    <option>Bangalore, India</option>
                    <option>Remote</option>
                </select>
                <button type="submit"><i class="fas fa-search"></i> Search</button>
            </form>
        </div>
    </section>

    <!-- Main Content -->
    <section class="content-section">
        <!-- Filters Sidebar -->
        <aside class="filters-sidebar">
            <h4>Filter Jobs</h4>

            <div>
                <strong>Job Type</strong>
                <label><input type="checkbox" name="jobType" value="Full-time" /> Full-time</label>
                <label><input type="checkbox" name="jobType" value="Part-time" /> Part-time</label>
                <label><input type="checkbox" name="jobType" value="Contract" /> Contract</label>
                <label><input type="checkbox" name="jobType" value="Internship" /> Internship</label>
                <label><input type="checkbox" name="jobType" value="Remote" /> Remote</label>
            </div>

            <div class="mt-4">
                <strong>Experience Level</strong>
                <label><input type="radio" name="experience" value="Entry" /> Entry Level</label>
                <label><input type="radio" name="experience" value="Mid" /> Mid Level</label>
                <label><input type="radio" name="experience" value="Senior" /> Senior Level</label>
            </div>

            <div class="mt-4">
                <strong>Salary Range</strong>
                <select name="salaryRange" class="form-control mt-2">
                    <option value="">Select Salary Range</option>
                    <option value="0-50000">$0 - $50,000</option>
                    <option value="50000-100000">$50,000 - $100,000</option>
                    <option value="100000-150000">$100,000 - $150,000</option>
                    <option value="150000+">$150,000+</option>
                </select>
            </div>
        </aside>

        <!-- Jobs List -->
        <div class="jobs-list">
            <!-- Job Card 1 -->
            <div class="job-card">
                <h5>Senior Full Stack Developer</h5>
                <div class="company">Tech Innovators Inc.</div>
                <div>
                    <span class="location"><i class="fas fa-map-marker-alt"></i> San Francisco, CA</span>
                    <span class="type badge badge-primary">Full-time</span>
                    <span class="salary">$120,000 - $140,000</span>
                </div>
                <p class="description">
                    Lead a dynamic development team building scalable web applications using Java, React, and AWS.
                </p>
                <button class="apply-btn" onclick="location.href='Apply.jsp'">Apply Now</button>
            </div>

            <!-- Job Card 2 -->
            <div class="job-card">
                <h5>Data Scientist</h5>
                <div class="company">DataMinds Analytics</div>
                <div>
                    <span class="location"><i class="fas fa-map-marker-alt"></i> New York, NY</span>
                    <span class="type badge badge-success">Contract</span>
                    <span class="salary">$90,000 - $110,000</span>
                </div>
                <p class="description">
                    Work with big data and machine learning models to derive actionable insights and predictions.
                </p>
                <button class="apply-btn" onclick="location.href='Apply.jsp'">Apply Now</button>
            </div>

            <!-- Job Card 3 -->
            <div class="job-card">
                <h5>UX/UI Designer</h5>
                <div class="company">Creative Pulse</div>
                <div>
                    <span class="location"><i class="fas fa-map-marker-alt"></i> Remote</span>
                    <span class="type badge badge-info">Remote</span>
                    <span class="salary">$70,000 - $90,000</span>
                </div>
                <p class="description">
                    Design intuitive user interfaces and improve user experience for our mobile and web platforms.
                </p>
                <button class="apply-btn" onclick="location.href='Apply.jsp'">Apply Now</button>
            </div>

            <!-- Job Card 4 -->
            <div class="job-card">
                <h5>Junior Software Engineer</h5>
                <div class="company">BrightTech Solutions</div>
                <div>
                    <span class="location"><i class="fas fa-map-marker-alt"></i> Bangalore, India</span>
                    <span class="type badge badge-warning">Internship</span>
                    <span class="salary">Stipend</span>
                </div>
                <p class="description">
                    Join as an intern and work on cutting-edge Java and Python projects with guidance from senior developers.
                </p>
                <button class="apply-btn" onclick="location.href='Apply.jsp'">Apply Now</button>
            </div>

        </div>
    </section>

    <!-- Footer -->
    <footer class="text-center py-4" style="background:#0a66c2; color:#fff;">
        &copy; 2025 TalentSync. All rights reserved.
    </footer>

    <!-- Bootstrap JS and dependencies -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script
        src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>
