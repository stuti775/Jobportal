<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Job</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background:#f5f7fa;
}

.card{
    border:none;
    border-radius:15px;
}

</style>

</head>
<body>

<div class="container mt-5">

    <div class="row justify-content-center">

        <div class="col-md-7">

            <div class="card shadow p-4">

                <h2 class="text-center mb-4">Add New Job</h2>

                <form action="../addJob" method="post">

                    <div class="mb-3">
                        <label>Job Title</label>
                        <input type="text"
                               name="title"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Company Name</label>
                        <input type="text"
                               name="company"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Location</label>
                        <input type="text"
                               name="location"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Salary</label>
                        <input type="text"
                               name="salary"
                               class="form-control"
                               required>
                    </div>

                    <div class="mb-3">
                        <label>Description</label>
                        <textarea name="description"
                                  rows="5"
                                  class="form-control"
                                  required></textarea>
                    </div>

                    <button type="submit"
                            class="btn btn-dark w-100">
                        Add Job
                    </button>

                </form>

            </div>

        </div>

    </div>

</div>

</body>
</html>