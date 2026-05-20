<%@ page import="java.sql.*" %>
<%@ page import="com.jobportal.db.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<nav class="navbar navbar-dark bg-dark shadow">

<div class="container">

<a class="navbar-brand fw-bold" href="#">
<i class="fa-solid fa-briefcase"></i> Job Portal
</a>

</div>

</nav>

<div class="container py-5">

<h1 class="text-center mb-5 fw-bold">
Latest Job Openings
</h1>

<div class="row g-4">

<%
Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement("select * from jobs");

ResultSet rs = ps.executeQuery();

while(rs.next()) {
%>

<div class="col-md-4">

<div class="card border-0 shadow-lg h-100 p-3">

<div class="card-body">

<h3 class="card-title fw-bold mb-3">
<%= rs.getString("title") %>
</h3>

<p>
<i class="fa-solid fa-building text-primary"></i>

<b>Company:</b>

<%= rs.getString("company") %>
</p>

<p>
<i class="fa-solid fa-location-dot text-danger"></i>

<b>Location:</b>

<%= rs.getString("location") %>
</p>

<p>
<i class="fa-solid fa-money-bill text-success"></i>

<b>Salary:</b>

<%= rs.getString("salary") %>
</p>

<p class="text-muted">
<%= rs.getString("description") %>
</p>

<button class="btn btn-success w-100">
Apply Now
</button>

</div>
</div>
</div>

<%
}
%>

</div>

</div>

</body>
</html>