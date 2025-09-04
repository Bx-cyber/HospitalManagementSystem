<%-- 
    Document   : addDoctor
    Created on : 17 Aug 2025, 12:27:43 pm
    Author     : Bx
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Add Doctor</title>

        <!-- Bootstrap & DataTables -->
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
        <link href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css" rel="stylesheet" />

        <style>
            body {
                font-family: "Segoe UI", sans-serif;
            }
            .sidebar {
                min-height: 100vh;
                background-color: #007bff;
                color: white;
            }
            .sidebar a {
                color: white;
                display: block;
                padding: 12px 20px;
                text-decoration: none;
            }
            .sidebar a:hover, .sidebar a.active {
                background-color: #0056b3;
                font-weight: bold;
            }

        </style>
    </head>
    <body>

        <div class="container-fluid">
            <div class="row">

                <!-- Sidebar -->
                <nav class="col-md-2 sidebar d-none d-md-block">
                    <div class="pt-3 ps-3 fw-bold">Admin Dashboard</div>
                    <a href="admindashboard.jsp" >👤 User Details</a>
                    <a href="viewAppointment.jsp">📅 Appointments</a>
                    <a href="doctorDetails.jsp">🩺 Doctor Details</a>
                    <a href="adminDetails.jsp">👨‍💼 Admin Details</a>
                    <a href="addDoctor.jsp" class="active">➕ Add doctor</a>
                    <a href="viewProfile.jsp">🙍‍♂️ My Profile</a>
                </nav>

                <!-- Main content -->
                <main class="col-md-10 ms-sm-auto px-md-4 content-area">
                    <div class="d-flex justify-content-between align-items-center mt-4 mb-3">
                        <h4 class="mb-4">Add Doctor</h4>
                        <a class="btn btn-danger contain" href="AdminLogout">Logout</a>
                    </div>
                    <div class="card p-4" style="max-width: 400px;">

                        <c:if test="${not empty alertMssg}">
                            <script>
                                alert("${alertMssg}");
                            </script>
                            <c:remove var="alertMssg" scope="session"/>
                        </c:if>
                            
                        <form action="DoctorServlet" method="post">
                            <div class="mb-3">
                                <label for="firstName" class="form-label">First Name:</label>
                                <input type="text" class="form-control" name="firstname" id="firstName" placeholder="First Name">
                            </div>
                            <div class="mb-3">
                                <label for="lastName" class="form-label">Last Name:</label>
                                <input type="text" class="form-control"  name="lastname" id="lastName" placeholder="Last Name">
                            </div>
                            <div class="mb-3">
                                <label for="email" class="form-label">Email:</label>
                                <input type="email" class="form-control" name="email" id="email" placeholder="Email">
                            </div>
                            <div class="mb-3">
                                <label for="gender" class="form-label">Gender:</label>
                                <input type="text" class="form-control" name="gender" id="gender" placeholder="Gender">
                            </div>
                            <div class="mb-3">
                                <label for="role" class="form-label">Role:</label>
                                <input type="text" class="form-control" name="role" id="role" placeholder="Role">
                            </div>
                            <button type="submit" class="btn btn-primary">Add</button>
                        </form>
                    </div>
                    <div class="text-center text-muted mt-5 small">
                        © 2025 All rights reserved | Hospital Management System
                </main>
            </div>
        </div>

        <!-- Scripts -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
        <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>

        <script>
                                        $(document).ready(function () {
                                            $('#userTable').DataTable();
                                        });
        </script>

    </body>
</html>

