<%-- 
    Document   : viewProfile
    Created on : 17 Aug 2025, 2:16:03 pm
    Author     : Bx
--%>
<%@ page import="java.sql.*" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>My Profile</title>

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
        <%
            Integer adminId = (Integer) session.getAttribute("adminId");
            String url = "jdbc:mysql://localhost:3306/hospital";
            String user = "root";
            String pass = "";

            String firstName = "", lastName = "", email = "", lastLogin = "";
            String statusText = (session.getAttribute("adminStatus") != null)
                        ? (String) session.getAttribute("adminStatus")
                        : "Inactive";

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(url, user, pass);

                PreparedStatement ps = con.prepareStatement("SELECT * FROM admin WHERE id=?");
                ps.setInt(1, adminId);
                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    firstName = rs.getString("firstname");
                    lastName = rs.getString("lastname");
                    email = rs.getString("email");
                    lastLogin = rs.getString("last_seen");
                }
                
                con.close();
            } catch (Exception e) {
                out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
            }
        %>

        <div class="container-fluid">
            <div class="row">

                <!-- Sidebar -->
                <nav class="col-md-2 sidebar d-none d-md-block">
                    <div class="pt-3 ps-3 fw-bold">Admin Dashboard</div>
                    <a href="admindashboard.jsp" >👤 User Details</a>
                    <a href="viewAppointment.jsp">📅 Appointments</a>
                    <a href="doctorDetails.jspl">🩺 Doctor Details</a>
                    <a href="adminDetails.jsp">👨‍💼 Admin Details</a>
                    <a href="addDoctor.jsp" >➕ Add doctor</a>
                    <a href="viewProfile.jsp" class="active">🙍‍♂️ My Profile</a>
                </nav>

                <!-- Main content -->
                <main class="col-md-10 ms-sm-auto px-md-4 content-area">
                    <div class="d-flex justify-content-between align-items-center mt-4 mb-3">
                        <h4 class="mb-4">My Profile</h4>
                        <a class="btn btn-danger contain" href="AdminLogout">Logout</a>
                    </div>
                    <div class="card shadow p-4" style="max-width: 500px;">
                        <div class="text-center mb-4">
                            <h3 class="mb-0"><%= firstName + " " + lastName%></h3>
                        </div>
                        <hr>
                        <p><strong>Email: </strong><%= email%></p>
                        <p><strong>Last Login: </strong><%= lastLogin%></p>
                        <p><strong>Status: </strong> <span class="badge <%= ("Active".equals(statusText)) ? "bg-success" : "bg-danger"%>">
                                <%= statusText%></span></p>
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

