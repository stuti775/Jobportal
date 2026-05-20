<%@page import="java.sql.*"%>
<%@page import="com.jobportal.db.DBConnection"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Jobs</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f5f7fa;
}

.job-card{
    border:none;
    border-radius:15px;
    transition:0.3s;
}

.job-card:hover{
    transform:translateY(-5px);
}

</style>

</head>
<body>

<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="#">
            Job Portal
        </a>
    </div>
</nav>

<div class="container mt-5">

    <h2 class="mb-4 text-center">
        Available Jobs
    </h2>

    <div class="row">

<%

try{

    Connection con = DBConnection.getConnection();

    PreparedStatement ps =
        con.prepareStatement("SELECT * FROM jobs");

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

%>

    <div class="col-md-4 mb-4">

        <div class="card shadow job-card p-3 h-100">

            <h4>
                <%= rs.getString("title") %>
            </h4>

            <h6 class="text-muted">
                <%= rs.getString("company") %>
            </h6>

            <p>
                Location <%= rs.getString("location") %>
            </p>

            <p>
                Salary <%= rs.getString("salary") %>
            </p>

            <p>
                <%= rs.getString("description") %>
            </p>

            <a href="apply.jsp?id=<%= rs.getInt("id") %>"
   				class="btn btn-dark mt-auto">

   				Apply Now

			</a>

        </div>

    </div>

<%

    }

}catch(Exception e){

    e.printStackTrace();
}

%>

    </div>

</div>

</body>
</html>