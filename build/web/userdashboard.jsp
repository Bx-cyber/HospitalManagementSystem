<%-- 
    Document   : userdashboard
    Created on : 8 Aug 2025, 7:47:02 pm
    Author     : Bx
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Hospital Management System</title>

        <link rel="stylesheet" href="userdashboard.css" />

        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">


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
                    <ul class="navbar-nav me-3 ">
                        <li class="nav-item contain">
                            <a class="nav-link active-page" href="userdashboard.jsp"
                               >Home</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="aboutus.jsp">About</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="department.jsp">Departments</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="doctor.jsp">Doctors</a>
                        </li>
                    </ul>
                    <a class="btn btn-primary m-3" data-bs-toggle="modal" data-bs-target="#appointmentModal">Make an Appointment</a>
                    <a class="btn btn-danger contain" href="UserLogout">Logout</a>
                </div>
            </div>
        </nav>

        <!-- Appointment Modal -->
        <div class="modal fade" id="appointmentModal" tabindex="-1" aria-labelledby="appointmentModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title" id="appointmentModalLabel">Appointment</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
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
        <section class="hero">
            <div class="container">
                <h1 class="display-5 fw-bold">THE MOST VALUABLE THING IS YOUR HEALTH</h1>
                <p>We care about your health. Even the all-powerful Pointing has no control about the blind texts...</p>
            </div>
        </section>

        <!-- Department Section -->
        <section class="department-section">
            <div class="container">
                <div class="row g-0">
                    <!-- Sidebar -->
                    <div class="col-md-4">
                        <div class="dept-sidebar h-100">
                            <div class="nav flex-column nav-pills" id="v-pills-tab" role="tablist" aria-orientation="vertical">
                                <button class="nav-link active" id="v-pills-cardiology-tab" data-bs-toggle="pill" data-bs-target="#v-pills-cardiology" type="button" role="tab">
                                    <i class="fas fa-heartbeat"></i> Cardiology
                                </button>
                                <button class="nav-link" id="v-pills-neurology-tab" data-bs-toggle="pill" data-bs-target="#v-pills-neurology" type="button" role="tab">
                                    <i class="fas fa-brain"></i> Neurology
                                </button>
                                <button class="nav-link" id="v-pills-diagnostic-tab" data-bs-toggle="pill" data-bs-target="#v-pills-diagnostic" type="button" role="tab">
                                    <i class="fa-solid fa-stethoscope"></i> Diagnostic
                                </button>
                                <button class="nav-link" id="v-pills-dental-tab" data-bs-toggle="pill" data-bs-target="#v-pills-dental" type="button" role="tab">
                                    <i class="fas fa-tooth"></i> Dental
                                </button>
                                <button class="nav-link" id="v-pills-eye-tab" data-bs-toggle="pill" data-bs-target="#v-pills-eye" type="button" role="tab">
                                    <i class="fas fa-eye"></i> Ophthalmology
                                </button>
                                <button class="nav-link" id="v-pills-emergency-tab" data-bs-toggle="pill" data-bs-target="#v-pills-emergency" type="button" role="tab">
                                    <i class="fas fa-ambulance"></i> Emergency
                                </button>
                            </div>
                        </div>
                    </div>

                    <!-- Content -->
                    <div class="col-md-8">
                        <div class="tab-content dept-content" id="v-pills-tabContent">
                            <div class="tab-pane fade show active" id="v-pills-cardiology" role="tabpanel">
                                <div class="dept-icon"><i class="fas fa-heartbeat"></i></div>
                                <h4>Cardiology Department</h4>
                                <p>Lorem ipsum dolor sit amet, consectetur adipisicing elit. Nesciunt voluptate, quibusdam sunt iste dolores consequatur.</p>
                                <p>Inventore fugit error iure nisi reiciendis fugiat illo pariatur quam sequi quod iusto facilis officia nobis sit quis molestias asperiores rem, blanditiis!</p>
                                <a href="#" class="btn btn-primary">Learn More</a>
                            </div>

                            <div class="tab-pane fade" id="v-pills-neurology" role="tabpanel">
                                <div class="dept-icon"><i class="fas fa-brain"></i></div>
                                <h4>Neurology Department</h4>
                                <p>We specialize in brain, spine, and nerve disorders. Our team provides accurate diagnosis and effective treatments.</p>
                                <a href="#" class="btn btn-primary">Learn More</a>
                            </div>

                            <div class="tab-pane fade" id="v-pills-diagnostic" role="tabpanel">
                                <div class="dept-icon"><i class="fa-solid fa-stethoscope"></i></div>
                                <h4>Diagnostic Department</h4>
                                <p>High-precision imaging and testing technologies for faster diagnosis and better treatment outcomes.</p>
                                <a href="#" class="btn btn-primary">Learn More</a>
                            </div>

                            <div class="tab-pane fade" id="v-pills-dental" role="tabpanel">
                                <div class="dept-icon"><i class="fas fa-tooth"></i></div>
                                <h4>Dental Department</h4>
                                <p>Comprehensive dental care from cleanings to cosmetic and surgical procedures.</p>
                                <a href="#" class="btn btn-primary">Learn More</a>
                            </div>

                            <div class="tab-pane fade" id="v-pills-eye" role="tabpanel">
                                <div class="dept-icon"><i class="fas fa-eye"></i></div>
                                <h4>Ophthalmology Department</h4>
                                <p>Expert eye care and vision solutions, including laser treatment and surgery.</p>
                                <a href="#" class="btn btn-primary">Learn More</a>
                            </div>

                            <div class="tab-pane fade" id="v-pills-emergency" role="tabpanel">
                                <div class="dept-icon"><i class="fas fa-ambulance"></i></div>
                                <h4>Emergency Department</h4>
                                <p>Open 24/7 for immediate care with fast response and trained trauma professionals.</p>
                                <a href="#" class="btn btn-primary">Learn More</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Experienced Doctors -->
        <section class="py-5 bg-light">
            <div class="container text-center">
                <h3 class="mb-4">OUR EXPERIENCED DOCTORS</h3>
                <div class="row g-4">
                    <div class="col-md-3">
                        <img src="https://randomuser.me/api/portraits/men/1.jpg" class="img-fluid rounded-circle mb-2" />
                        <h6>Aldin Powell</h6>
                        <p>Cardiologist</p>
                    </div>
                    <div class="col-md-3">
                        <img src="https://randomuser.me/api/portraits/men/2.jpg" class="img-fluid rounded-circle mb-2" />
                        <h6>Aldin Powell</h6>
                        <p>Surgeon</p>
                    </div>
                    <div class="col-md-3">
                        <img src="https://randomuser.me/api/portraits/women/3.jpg" class="img-fluid rounded-circle mb-2" />
                        <h6>Aldin Powell</h6>
                        <p>Pediatrician</p>
                    </div>
                    <div class="col-md-3">
                        <img src="https://randomuser.me/api/portraits/men/4.jpg" class="img-fluid rounded-circle mb-2" />
                        <h6>Aldin Powell</h6>
                        <p>Physician</p>
                    </div>
                </div>
            </div>
        </section>


        <!-- Fun Facts -->
        <section class="fun-facts">
            <div class="container">
                <h3>SOME FUN FACTS</h3>
                <div class="row mt-4">
                    <div class="col-md-3">
                        <h2>12</h2>
                        <p>Hospitals</p>
                    </div>
                    <div class="col-md-3">
                        <h2>41</h2>
                        <p>Doctors</p>
                    </div>
                    <div class="col-md-3">
                        <h2>20</h2>
                        <p>Departments</p>
                    </div>
                    <div class="col-md-3">
                        <h2>41</h2>
                        <p>Branches</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="py-5 bg-light">
            <div class="container text-center">
                <h3 class="mb-4">TESTIMONIALS</h3>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="p-4 border rounded shadow-sm">
                            <p>“Far far away, behind the word mountains...”</p>
                            <h6>Dennis Glenn</h6>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="p-4 border rounded shadow-sm">
                            <p>“Great experience with this hospital...”</p>
                            <h6>Dennis Glenn</h6>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="p-4 border rounded shadow-sm">
                            <p>“I trust their doctors completely...”</p>
                            <h6>Dennis Glenn</h6>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Recent Blogs -->
        <section class="py-5">
            <div class="container text-center">
                <h3 class="mb-4">RECENT FROM BLOG</h3>
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="card">
                            <img src="https://source.unsplash.com/400x300/?hospital,technology" class="card-img-top" />
                            <div class="card-body">
                                <h5 class="card-title">New Technology Facilities</h5>
                                <p class="card-text">A small river named Duden flows by their place...</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <img src="https://source.unsplash.com/400x300/?hospital,building" class="card-img-top" />
                            <div class="card-body">
                                <h5 class="card-title">New Infrastructure</h5>
                                <p class="card-text">Separated they live in Bookmarksgrove...</p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <img src="https://source.unsplash.com/400x300/?hospital,nurse" class="card-img-top" />
                            <div class="card-body">
                                <h5 class="card-title">Staff Training Programs</h5>
                                <p class="card-text">Even the all-powerful Pointing has no control...</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Newsletter -->
        <section class="newsletter">
            <div class="container">
                <h4 class="mb-4">SUBSCRIBE TO OUR NEWSLETTER</h4>
                <form class="d-flex justify-content-center">
                    <input type="email" class="form-control w-25 me-2" placeholder="Enter email address">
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
                        <p>Far from the countries Vokalia and Consonantia, there live the blind texts.</p>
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
                        <p>Email: info@example.com<br>Phone: +91 9876543210</p>
                        <div>
                            <a href="#"><i class="fab fa-facebook me-2"></i></a>
                            <a href="#"><i class="fab fa-twitter me-2"></i></a>
                            <a href="#"><i class="fab fa-instagram"></i></a>
                        </div>
                    </div>
                </div>
                <hr class="mt-4" />
                <p class="text-center mb-0">© 2025 All rights reserved | Hospital Management System</p>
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

