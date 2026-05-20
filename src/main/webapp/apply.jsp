<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Apply Job</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f5f7fa;
}

.apply-box{
    width:500px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:15px;
}

</style>

</head>
<body>

<div class="apply-box shadow">

    <h2 class="text-center mb-4">
        Apply For Job
    </h2>

    <form action="applyJob" method="post">

        <input type="hidden"
               name="jobId"
               value="<%= request.getParameter("id") %>">

        <div class="mb-3">

            <label>Your Email</label>

            <input type="email"
                   name="email"
                   class="form-control"
                   required>

        </div>

        <div class="mb-3">

            <label>Resume Link</label>

            <input type="text"
                   name="resume"
                   class="form-control"
                   placeholder="Paste Google Drive Resume Link"
                   required>

        </div>

        <button type="submit"
                class="btn btn-dark w-100">

            Submit Application

        </button>

    </form>

</div>

</body>
</html>