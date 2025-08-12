<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Careers | TalentSync - Your Career Partner</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet" />

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css" />

    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        body {
            font-family: 'Inter', sans-serif;
            background-color: #f9fbfd;
            color: #222;
            margin: 0;
            padding: 0;
        }

        /* Navbar */
        .navbar {
            background-color: #0a66c2;
            padding: 1rem 2rem;
        }

        .navbar-brand,
        .nav-link {
            color: #fff !important;
            font-weight: 700;
        }

        .nav-link:hover {
            color: #ffdd57 !important;
        }

        /* Hero Section */
      .hero {
    background: url('https://images.unsplash.com/photo-1551836022-d5d88e9218df?auto=format&fit=crop&w=1470&q=80')
        center center/cover no-repeat;
    height: 60vh;
    color: white;
    display: flex;
    align-items: center;
    justify-content: center;
    text-align: center;
    padding: 0 1rem;
}
      

        .hero h1 {
            font-size: 3.5rem;
            font-weight: 700;
            text-shadow: 2px 2px 8px rgba(0, 0, 0, 0.7);
            margin-bottom: 1rem;
        }

        .hero p {
            font-size: 1.4rem;
            max-width: 700px;
            text-shadow: 1px 1px 6px rgba(0, 0, 0, 0.6);
        }

        /* Content Section */
        .content {
            max-width: 1100px;
            margin: 4rem auto;
            padding: 0 1rem;
        }

        .section-title {
            font-weight: 700;
            font-size: 2.5rem;
            color: #0a66c2;
            margin-bottom: 2rem;
            text-align: center;
        }

        /* Problem Section */
        .problem-section {
            background: #fff;
            padding: 3rem 2rem;
            border-radius: 12px;
            box-shadow: 0 6px 16px rgb(10 102 194 / 0.15);
            margin-bottom: 4rem;
            line-height: 1.7;
            font-size: 1.15rem;
            color: #444;
        }

        /* Features Section */
        .features {
            display: flex;
            justify-content: space-between;
            gap: 2rem;
            flex-wrap: wrap;
        }

        .feature-card {
            background: white;
            border-radius: 12px;
            padding: 2rem 1.5rem;
            flex: 1 1 280px;
            box-shadow: 0 4px 14px rgb(10 102 194 / 0.12);
            text-align: center;
            transition: transform 0.3s ease;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgb(10 102 194 / 0.2);
        }

        .feature-card i {
            font-size: 3.5rem;
            color: #0a66c2;
            margin-bottom: 1rem;
        }

        .feature-card h3 {
            font-weight: 700;
            font-size: 1.5rem;
            margin-bottom: 1rem;
            color: #0a66c2;
        }

        .feature-card p {
            color: #555;
            font-size: 1.05rem;
            line-height: 1.5;
        }

        /* CTA Section */
        .cta-section {
            background-color: #0a66c2;
            color: white;
            padding: 3rem 2rem;
            border-radius: 12px;
            text-align: center;
            margin: 5rem 1rem 3rem;
            box-shadow: 0 10px 30px rgb(10 102 194 / 0.3);
        }

        .cta-section h2 {
            font-weight: 700;
            font-size: 2.8rem;
            margin-bottom: 1rem;
        }

        .cta-section p {
            font-size: 1.25rem;
            margin-bottom: 2rem;
            max-width: 700px;
            margin-left: auto;
            margin-right: auto;
        }

        .btn-cta {
            background-color: #ffd700;
            color: #0a66c2;
            font-weight: 700;
            padding: 0.9rem 2.8rem;
            font-size: 1.15rem;
            border-radius: 50px;
            border: none;
            cursor: pointer;
            transition: background-color 0.3s ease;
            box-shadow: 0 6px 15px rgb(255 215 0 / 0.6);
        }

        .btn-cta:hover {
            background-color: #e6c200;
            box-shadow: 0 8px 20px rgb(230 194 0 / 0.8);
        }

        /* Footer */
        footer {
            background-color: #0a66c2;
            color: white;
            text-align: center;
            padding: 1.5rem 1rem;
            font-weight: 500;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .features {
                flex-direction: column;
            }

            .feature-card {
                max-width: 450px;
                margin: 0 auto 2rem;
            }

            .hero h1 {
                font-size: 2.5rem;
            }
        }

        @media (max-width: 500px) {
            .hero h1 {
                font-size: 1.9rem;
            }

            .hero p {
                font-size: 1.1rem;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg">
        <a class="navbar-brand" href="#">TalentSync</a>
        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navMenu"
            aria-controls="navMenu" aria-expanded="false" aria-label="Toggle navigation">
            <span><i class="fas fa-bars" style="color: white;"></i></span>
        </button>

        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav ml-auto">
                <li class="nav-item"><a href="#" class="nav-link">Home</a></li>
                <li class="nav-item active"><a href="#" class="nav-link">Careers</a></li>
                <li class="nav-item"><a href="#" class="nav-link">Jobs</a></li>
                <li class="nav-item"><a href="#" class="nav-link">Messages</a></li>
                <li class="nav-item"><a href="#" class="nav-link">Profile</a></li>
            </ul>
        </div>
    </nav>

    <!-- Hero Section -->
   <!-- Hero Section -->
<section class="hero">
    <div>
        <h1>Your Career, Our Mission</h1>
        <p>
            Navigating the job market can be tough. TalentSync empowers you with the tools, insights, and connections
            to land your dream job faster and easier.
        </p>
    </div>
</section>
   

    <!-- Content Section -->
    <main class="content">
        <!-- Problem Description -->
        <section class="problem-section">
            <h2 class="section-title">Why Career Growth is Challenging Today</h2>
            <p>
                In today's fast-paced world, job seekers face multiple hurdles: lack of clear guidance, overwhelming options,
                and difficulty connecting with the right opportunities. Employers struggle to find qualified talent efficiently.
                This gap can delay career progress and cause frustration for both sides.
            </p>
            <p>
                TalentSync bridges this divide by offering a smart platform that combines advanced job search, personalized
                career insights, and direct communication tools — all in one place.
            </p>
        </section>

        <!-- Features -->
        <section>
            <h2 class="section-title">How TalentSync Solves Your Career Problems</h2>
            <div class="features">
                <article class="feature-card">
                    <i class="fas fa-search"></i>
                    <h3>Smart Job Matching</h3>
                    <p>Get job recommendations tailored to your skills, experience, and preferences using intelligent algorithms.</p>
                </article>

                <article class="feature-card">
                    <i class="fas fa-comments"></i>
                    <h3>Direct Messaging</h3>
                    <p>Connect directly with recruiters and hiring managers for faster responses and meaningful conversations.</p>
                </article>

                <article class="feature-card">
                    <i class="fas fa-chart-line"></i>
                    <h3>Career Insights</h3>
                    <p>Access data-driven insights about industries, companies, and job trends to make informed career decisions.</p>
                </article>

                <article class="feature-card">
                    <i class="fas fa-clipboard-check"></i>
                    <h3>Easy Application Process</h3>
                    <p>Apply to jobs quickly with your saved profile and track all your applications in one dashboard.</p>
                </article>
            </div>
        </section>

        <!-- Call to Action -->
        <section class="cta-section">
            <h2>Ready to Take the Next Step?</h2>
            <p>Join thousands of professionals who have transformed their careers with TalentSync. Your dream job is just a few clicks away.</p>
            <button class="btn-cta" onclick="location.href='Myjobs.jsp'">Explore Jobs Now</button>
        </section>
    </main>

    <!-- Footer -->
    <footer>
        &copy; 2025 TalentSync | Empowering Your Career Journey
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
