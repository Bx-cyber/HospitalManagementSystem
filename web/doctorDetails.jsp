<%-- 
    Document   : doctorDetails
    Created on : 17 Aug 2025, 11:36:53 am
    Author     : Bx
--%>

<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page import="java.time.*"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%

    List<Map<String, Object>> appointments = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital", "root", "");
        PreparedStatement ps = con.prepareStatement(
                "SELECT id, firstname, lastname, email, gender, role, last_seen FROM doctor"
        );
        ResultSet rs = ps.executeQuery();

        DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd-MM-yyyy, hh:mm a");

        while (rs.next()) {
            Map<String, Object> appt = new HashMap<>();
            appt.put("id", rs.getInt("id"));
            appt.put("firstname", rs.getString("firstname"));
            appt.put("lastname", rs.getString("lastname"));
            appt.put("email", rs.getString("email"));
            appt.put("gender", rs.getString("gender"));
            appt.put("role", rs.getString("role"));

            Timestamp regTs = rs.getTimestamp("last_seen");
            if (regTs != null) {
                LocalDateTime ldt = regTs.toLocalDateTime();
                appt.put("last_seen", ldt.format(dtf));
            } else {
                appt.put("last_seen", "");
            }
            appointments.add(appt);
        }

        con.close();
    } catch (Exception e) {
        out.println("<p style='color:red'>Error: " + e.getMessage() + "</p>");
    }
%>


<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Doctor Details</title>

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
            .content-area {
                background-color: #f9f9f9;
                min-height: 100vh;
            }
            .dashboard-header {
                background-color: #007bff;
                color: white;
                padding: 10px 20px;
            }
            .table-section {
                background: white;
                border-radius: 5px;
                padding: 20px;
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
                    <a href="doctorDetails.jsp" class="active">🩺 Doctor Details</a>
                    <a href="adminDetails.jsp">👨‍💼 Admin Details</a>
                    <a href="addDoctor.jsp">➕ Add doctor</a>
                    <a href="viewProfile.jsp">🙍‍♂️ My Profile</a>
                </nav>

                <!-- Main content -->
                <main class="col-md-10 ms-sm-auto px-md-4 content-area">
                    <div class="d-flex justify-content-between align-items-center mt-4 mb-3">
                        <h4>Dashboard / Overview</h4>
                        <a class="btn btn-danger contain" href="AdminLogout">Logout</a>
                    </div>

                    <div class="table-section shadow-sm">
                        <h5 class="fw-bold mb-3 text-primary">Data Table</h5>

                        <div class="table-responsive">
                            <table id="userTable" class="table table-bordered table-striped">
                                <thead>
                                    <tr>
                                        <th>Id</th><th>First Name</th><th>Last Name</th><th>Email</th>
                                        <th>Gender</th><th>Role</th><th>Last-seen</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <%
                                        for (Map<String, Object> appt : appointments) {
                                    %>
                                    <tr>
                                            <td><%=appt.get("id")%></td>
                                            <td><%=appt.get("firstname")%></td>
                                            <td><%=appt.get("lastname")%></td>
                                            <td><%=appt.get("email")%></td>
                                            <td><%=appt.get("gender")%></td>
                                            <td><%=appt.get("role")%></td>
                                            <td><%=appt.get("last_seen")%></td>
                                    </tr>
                                    <% }%>
                                </tbody>
                            </table>
                        </div>
                    </div>

                    <div class="text-center text-muted mt-5 small">
                        © 2025 All rights reserved | Hospital Management System
                    </div>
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

