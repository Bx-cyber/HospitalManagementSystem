<%-- 
    Document   : viewAppointment
    Created on : 17 Aug 2025, 11:30:10 am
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
        <meta name="viewport" content="width=device-width, initial-scale=1" />
        <title>Appointments</title>

        <!-- Bootstrap & DataTables -->
        <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
            rel="stylesheet"
            />
        <link
            href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css"
            rel="stylesheet"
            />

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
            .sidebar a:hover,
            .sidebar a.active {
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

            .status-checked {
                color: green;
                font-weight: bold;
            }
            .status-pending {
                color: red;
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
                    <a href="admindashboard.jsp">👤 User Details</a>
                    <a href="viewAppointment.jsp" class="active">📅 Appointments</a>
                    <a href="doctorDetails.jsp">🩺 Doctor Details</a>
                    <a href="adminDetails.jsp">👨‍💼 Admin Details</a>
                    <a href="addDoctor.jsp">➕ Add doctor</a>
                    <a href="viewProfile.jsp">🙍‍♂️ My Profile</a>
                </nav>

                <!-- Main content -->
                <main class="col-md-10 ms-sm-auto px-md-4 content-area">
                    <div
                        class="d-flex justify-content-between align-items-center mt-4 mb-3"
                        >
                        <h4>Dashboard / Overview</h4>
                        <a class="btn btn-danger contain" href="AdminLogout">Logout</a>
                    </div>

                    <div class="table-section shadow-sm">
                        <h5 class="fw-bold mb-3 text-primary">Data Table</h5>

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
                                        <th>Reg.Time</th>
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
                $("#userTable").DataTable();
            });
        </script>
    </body>
</html>

