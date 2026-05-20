<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>
<body>

<nav class="navbar navbar-dark bg-dark">
    <div class="container-fluid">
        <span class="navbar-brand">Admin Dashboard</span>
    </div>
</nav>

<div class="container mt-5">

    <div class="row">

        <div class="col-md-4">
            <div class="card shadow p-4">

                <h4>Add Jobs</h4>

                <a href="addJob.jsp" class="btn btn-primary mt-3">
                    Add Job
                </a>

            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow p-4">

                <h4>Manage Jobs</h4>

                <a href="manageJobs.jsp" class="btn btn-success mt-3">
                    Manage
                </a>

            </div>
        </div>

    </div>

</div>

</body>
</html>