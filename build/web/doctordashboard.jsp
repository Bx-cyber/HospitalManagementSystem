<%-- 
    Document   : doctordashboard
    Created on : 14 Aug 2025, 7:05:06 pm
    Author     : Bx
--%>
<%@page import="java.sql.*"%>
<%@page import="java.util.*"%>
<%@page import="java.time.*"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String doctorEmail = (String) session.getAttribute("doctorEmail");
    String doctorName = (String) session.getAttribute("doctorName");

    if (doctorEmail == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    List<Map<String, Object>> appointments = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/hospital", "root", "");
        PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM appointments ORDER BY reg_time DESC"
        );
        ResultSet rs = ps.executeQuery();

        DateTimeFormatter dtf = DateTimeFormatter.ofPattern("dd-MM-yyyy, hh:mm a");
        DateTimeFormatter df = DateTimeFormatter.ofPattern("dd-MM-yyy");
        DateTimeFormatter tf = DateTimeFormatter.ofPattern("hh:mm a");

        while (rs.next()) {
            Map<String, Object> appt = new HashMap<>();
            appt.put("id", rs.getInt("id"));
            appt.put("name", rs.getString("name"));
            appt.put("email", rs.getString("email"));
            
            LocalDate localDate = rs.getDate("date").toLocalDate();
            appt.put("date", localDate.format(df));
            
            LocalTime localTime = rs.getTime("time").toLocalTime();
            appt.put("time", localTime.format(tf));
            
            appt.put("description", rs.getString("description"));

            Timestamp regTs = rs.getTimestamp("reg_time");
            if (regTs != null) {
                LocalDateTime ldt = regTs.toLocalDateTime();
                appt.put("reg_time", ldt.format(dtf));
            } else {
                appt.put("reg_time", "");
            }

            appt.put("status", rs.getInt("status"));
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
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Doctor Dashboard</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css" rel="stylesheet" />
        <style>
            body {
                background-color: #f8f9fa;
                font-family: 'Segoe UI', sans-serif;
            }
            .sidebar {
                height: 100vh;
                background-color: #343a40;
                color: white;
            }
            .sidebar a {
                color: white;
                text-decoration: none;
                display: block;
                padding: 15px 20px;
            }
            .sidebar a:hover {
                background-color: #495057;
            }
            .header-bar {
                display: flex;
                justify-content: space-between;
                align-items: center;
            }
            .header-bar .logout {
                color: red;
                border: 1px solid red;
                padding: 4px 10px;
                border-radius: 4px;
                text-decoration: none;
            }
            .status-badge {
                background-color: #f8d7da;
                color: #c82333;
                border: 1px solid #f5c6cb;
                padding: 3px 10px;
                border-radius: 20px;
            }
            .offcanvas-header {
                background-color: #343a40;
                color: white;
            }
            .table-section {
                background: white;
                border-radius: 5px;
                padding: 20px;
            }
        </style>
    </head>
    <body>

        <!-- Top Navbar for Mobile -->
        <nav class="navbar navbar-dark bg-dark d-md-none">
            <div class="container-fluid">
                <button class="btn btn-outline-light" type="button" data-bs-toggle="offcanvas" data-bs-target="#offcanvasSidebar">
                    ☰
                </button>
                <span class="navbar-brand mb-0 h1">Doctor Dashboard</span>
            </div>
        </nav>

        <!-- Sidebar for Desktop and Offcanvas for Mobile -->
        <div class="offcanvas offcanvas-start d-md-none" tabindex="-1" id="offcanvasSidebar">
            <div class="offcanvas-header">
                <h5 class="offcanvas-title">Menu</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="offcanvas"></button>
            </div>
            <div class="offcanvas-body sidebar">
                <a href="#">📅 Appointments</a>
            </div>
        </div>

        <div class="container-fluid">
            <div class="row">
                <!-- Static Sidebar for Desktop -->
                <div class="col-md-2 d-none d-md-block sidebar pt-4">
                    <a href="#">📅 Appointments</a>
                </div>

                <!-- Main Content -->
                <div class="col-md-10 py-4">
                    <div class="p-4 bg-white rounded shadow-sm">
                        <!-- Header -->
                        <div class="header-bar mb-3">
                            <h4 class="text-primary">Doctor Dashboard</h4>
                            <div>
                                <span class="me-3 fw-semibold">👤 <%=doctorName%><br><small><%=doctorEmail%></small></span>
                                <a class="btn btn-danger contain" href="DoctorLogout">Logout</a>
                            </div>
                        </div>

                        <!-- Appointments Table -->
                        <div class="table-section shadow-sm">
                            <div class="fw-bold mb-3 text-primary">Appointments</div>
                            
                            <div class="table-responsive">
                                <table id="userTable" class="table table-bordered table-striped">
                                    <thead>
                                        <tr>
                                            <th>Id</th>
                                            <th>Name</th>
                                            <th>Email</th>
                                            <th>Date</th>
                                            <th>Time</th>
                                            <th>Description</th>
                                            <th>Reg. Time</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <%
                                            for (Map<String, Object> appt : appointments) {
                                        %>
                                        <tr>
                                            <td><%=appt.get("id")%></td>
                                            <td><%=appt.get("name")%></td>
                                            <td><%=appt.get("email")%></td>
                                            <td><%=appt.get("date")%></td>
                                            <td><%=appt.get("time")%></td>
                                            <td><%=appt.get("description")%></td>
                                            <td><%=appt.get("reg_time")%></td>
                                            <td>
                                                <%
                                                    int status = (int) appt.get("status");
                                                    if (status == 1) {
                                                %>
                                                <span class="badge bg-danger">Pending</span>
                                                <%
                                                } else {
                                                %>
                                                <span class="badge bg-success">Checked</span>
                                                <%
                                                    }
                                                %>
                                            </td>
                                        </tr>
                                        <% }%>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <div class="text-center mt-4 text-muted small">
                            © 2025 All rights reserved | Hospital Management System
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Bootstrap JS and Icons -->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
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


