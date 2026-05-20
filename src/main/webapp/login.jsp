<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="css/style.css">

</head>

<body class="bg-light">

<div class="container d-flex justify-content-center align-items-center vh-100">

<div class="card shadow-lg border-0 p-5 register-card">

<h2 class="text-center mb-4">User Login</h2>

<form action="login" method="post">

<div class="mb-3">
<input type="email" class="form-control" name="email" placeholder="Enter Email" required>
</div>

<div class="mb-3">
<input type="password" class="form-control" name="password" placeholder="Enter Password" required>
</div>

<button type="submit" class="btn btn-dark w-100">
Login
</button>

</form>

<div class="text-center mt-3">
Don't have an account?
<a href="register.jsp">Register</a>
</div>

</div>
</div>

</body>
</html>