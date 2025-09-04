<%-- 
    Document   : doctor
    Created on : 8 Aug 2025, 8:03:05 pm
    Author     : Bx
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Hospital Management System</title>
        <link rel="stylesheet" href="doctor.css">
        <link
            href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
            rel="stylesheet"
            />

        <link
            rel="stylesheet"
            href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css"
            integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N"
            crossorigin="anonymous"
            />

        <link
            href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap"
            rel="stylesheet"
            />

        <link
            rel="stylesheet"
            href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
            />
    </head>
    <body>

        <!--Nav Bar-->
        <nav class="navbar navbar-expand-lg navbar-light bg-light">
            <div class="container">
                <span class="navbar-brand mb-0 h1">
                    <img
                        src="https://png.pngtree.com/png-vector/20220118/ourmid/pngtree-flat-hospital-building-icon-on-isolated-background-icon-service-city-vector-png-image_43883858.jpg"
                        width="30"
                        height="30"
                        class="d-inline-block align-top"
                        alt=""
                        />
                    Hospital Management System
                </span>
                <button
                    class="navbar-toggler"
                    type="button"
                    data-toggle="collapse"
                    data-target="#navbarNav"
                    aria-controls="navbarNav"
                    aria-expanded="false"
                    aria-label="Toggle navigation"
                    >
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav me-3">
                        <li class="nav-item contain">
                            <a class="nav-link " href="userdashboard.jsp">Home</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="aboutus.jsp"
                               >About</a
                            >
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="department.jsp">Departments</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link active-page" href="doctor.jsp">Doctors</a>
                        </li>
                    </ul>
                    <a
                        class="btn btn-primary m-3"
                        data-bs-toggle="modal"
                        data-bs-target="#appointmentModal"
                        >Make an Appointment</a
                    >
                    <a class="btn btn-danger contain" href="UserLogout">Logout</a>
                </div>
            </div>
        </nav>

        <!-- Appointment Modal -->
        <div
            class="modal fade"
            id="appointmentModal"
            tabindex="-1"
            aria-labelledby="appointmentModalLabel"
            aria-hidden="true"
            >
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="appointmentModalLabel">Appointment</h5>
                        <button
                            type="button"
                            class="btn-close"
                            data-bs-dismiss="modal"
                            aria-label="Close"
                            ></button>
                    </div>
                    <div class="modal-body">
                        <c:if test="${not empty alertMsg}">
                            <script>
                                alert("${alertMsg}");
                            </script>
                            <c:remove var="alertMsg" scope="session"/>
                        </c:if>



                        <form action="AppointServlet" method="post">
                            <div class="mb-3">
                                <label for="fullName" class="form-label">Full Name</label>
                                <input type="text" class="form-control" name="name" id="fullName" placeholder="Enter your full name">
                            </div>
                            <div class="mb-3">
                                <label for="emailAddress" class="form-label">Email</label>
                                <input type="email" class="form-control" name="email" id="emailAddress" placeholder="Enter your email">
                            </div>
                            <div class="row">
                                <div class="col-md-6 mb-3">
                                    <label for="date" class="form-label">Date</label>
                                    <input type="date" class="form-control" name="date" id="date">
                                </div>
                                <div class="col-md-6 mb-3">
                                    <label for="time" class="form-label">Time</label>
                                    <input type="time" class="form-control" name="time" id="time">
                                </div>
                            </div>
                            <div class="mb-3">
                                <label for="message" class="form-label">Message</label>
                                <textarea class="form-control" id="message" rows="3" name="message" placeholder="Type your message here..."></textarea>
                            </div>
                            <button type="submit" class="btn btn-primary">Send Message</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <!-- Hero Section -->
        <section class="hero-section">
            <div class="container">
                <small class="text-uppercase">Home Doctors</small>
                <h1 class="mt-2">WELL EXPERIENCED DOCTORS</h1>
            </div>
        </section>

        <!-- Doctor Listing -->
        <div class="container my-5">
            <div class="row g-4">
                <!-- Repeat this col for each doctor -->
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/men/75.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Neurologist</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/men/77.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Pediatrician</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/women/65.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Ophthalmologist</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/men/71.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Pulmonologist</p>
                        </div>
                    </div>
                </div>
                <!-- Repeat same 4 again for second row -->
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/men/75.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Neurologist</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/men/77.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Pediatrician</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/women/65.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Ophthalmologist</p>
                        </div>
                    </div>
                </div>
                <div class="col-sm-6 col-md-3">
                    <div class="card doctor-card text-center">
                        <img src="https://randomuser.me/api/portraits/men/71.jpg" class="card-img-top" alt="Doctor">
                        <div class="card-body">
                            <h6 class="card-title">Aldin Powell</h6>
                            <p class="text-muted small">Pulmonologist</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pagination -->
            <nav class="mt-5 d-flex justify-content-center">
                <ul class="pagination">
                    <li class="page-item"><a class="page-link" href="#">«</a></li>
                    <li class="page-item"><a class="page-link active-page" href="#">1</a></li>
                    <li class="page-item"><a class="page-link" href="#">2</a></li>
                    <li class="page-item"><a class="page-link" href="#">3</a></li>
                    <li class="page-item"><a class="page-link" href="#">4</a></li>
                    <li class="page-item"><a class="page-link" href="#">5</a></li>
                    <li class="page-item"><a class="page-link" href="#">»</a></li>
                </ul>
            </nav>
        </div>

        <!-- Newsletter -->
        <section class="newsletter">
            <div class="container">
                <h4 class="mb-4">SUBSCRIBE TO OUR NEWSLETTER</h4>
                <form class="d-flex justify-content-center">
                    <input
                        type="email"
                        class="form-control w-25 me-2"
                        placeholder="Enter email address"
                        />
                    <button class="btn btn-dark">Subscribe</button>
                </form>
            </div>
        </section>

        <!-- Footer -->
        <footer>
            <div class="container">
                <div class="row">
                    <div class="col-md-3">
                        <h6>Hospital Management System</h6>
                        <p>
                            Far from the countries Vokalia and Consonantia, there live the
                            blind texts.
                        </p>
                    </div>
                    <div class="col-md-3">
                        <h6>Information</h6>
                        <ul class="list-unstyled">
                            <li><a href="#">Appointments</a></li>
                            <li><a href="#">Our Specialists</a></li>
                            <li><a href="#">Why Choose Us</a></li>
                            <li><a href="#">Our Services</a></li>
                            <li><a href="#">Health Tips</a></li>
                        </ul>
                    </div>
                    <div class="col-md-3">
                        <h6>Site Links</h6>
                        <ul class="list-unstyled">
                            <li><a href="#">Home</a></li>
                            <li><a href="#">About</a></li>
                            <li><a href="#">Departments</a></li>
                            <li><a href="#">Doctors</a></li>
                            <li><a href="#">Blog</a></li>
                            <li><a href="#">Contact</a></li>
                        </ul>
                    </div>
                    <div class="col-md-3">
                        <h6>Have a Question?</h6>
                        <p>Email: info@example.com<br />Phone: +91 9876543210</p>
                        <div>
                            <a href="#"><i class="fab fa-facebook me-2"></i></a>
                            <a href="#"><i class="fab fa-twitter me-2"></i></a>
                            <a href="#"><i class="fab fa-instagram"></i></a>
                        </div>
                    </div>
                </div>
                <hr class="mt-4" />
                <p class="text-center mb-0">
                    © 2025 All rights reserved | Hospital Management System
                </p>
            </div>
        </footer>









        <script
            src="https://cdn.jsdelivr.net/npm/jquery@3.5.1/dist/jquery.slim.min.js"
            integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj"
            crossorigin="anonymous"
        ></script>
        <script
            src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-Fy6S3B9q64WdZWQUiU+q4/2Lc9npb8tCaSX9FK7E8HnRr0Jz8D6OP9dO5Vg3Q9ct"
            crossorigin="anonymous"
        ></script>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

    </body>
</html>
