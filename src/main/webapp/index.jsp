<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Job Portal</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
    <div class="container">

        <a class="navbar-brand fw-bold" href="#">
            <i class="fa-solid fa-briefcase"></i> JobPortal
        </a>

        <div>
            <a href="login.jsp" class="btn btn-outline-light me-2">
                Login
            </a>

            <a href="register.jsp" class="btn btn-primary">
                Register
            </a>
        </div>

    </div>
</nav>

<section class="hero-section d-flex align-items-center text-center">

    <div class="container">

        <h1 class="display-3 fw-bold text-white mb-4">
            Find Your Dream Job
        </h1>

        <p class="lead text-light mb-4">
            Professional Job Portal using Java, JSP, Servlet and MySQL
        </p>

        <a href="register.jsp" class="btn btn-primary btn-lg px-5 py-3">
            Get Started
        </a>

    </div>

</section>

<section class="container my-5">

<div class="row g-4">

<div class="col-md-4">
<div class="card shadow border-0 p-4 h-100 text-center">

<i class="fa-solid fa-laptop-code fa-3x text-primary mb-3"></i>

<h3>Tech Jobs</h3>

<p>Find software development and IT jobs.</p>

</div>
</div>

<div class="col-md-4">
<div class="card shadow border-0 p-4 h-100 text-center">

<i class="fa-solid fa-building fa-3x text-success mb-3"></i>

<h3>Top Companies</h3>

<p>Apply to leading companies and startups.</p>

</div>
</div>

<div class="col-md-4">
<div class="card shadow border-0 p-4 h-100 text-center">

<i class="fa-solid fa-user-tie fa-3x text-danger mb-3"></i>

<h3>Career Growth</h3>

<p>Build your career with the best opportunities.</p>

</div>
</div>

</div>

</section>

</body>
</html>