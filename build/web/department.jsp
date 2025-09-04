<%-- 
    Document   : department
    Created on : 8 Aug 2025, 8:01:00 pm
    Author     : Bx
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0" />
        <title>Hospital Management System</title>

        <link rel="stylesheet" href="department.css" />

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
                            <a class="nav-link" href="userdashboard.jsp">Home</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="aboutus.jsp">About</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link active-page" href="department.jsp">Departments</a>
                        </li>
                        <li class="nav-item contain">
                            <a class="nav-link" href="doctor.jsp">Doctors</a>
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
                <small class="text-uppercase">Home Departments</small>
                <h1 class="mt-2">DEPARTMENTS</h1>
            </div>
        </section>

        <!-- Department Grid -->
        <section class="py-5">
            <div class="container">
                <div class="row g-4">
                    <!-- Department Card -->
                    <div class="col-md-4">
                        <div class="department-card">
                            <img
                                src="https://images.unsplash.com/photo-1728342057908-7f6c4a3262f8?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
                                class="img-fluid mb-3"
                                alt="Dental"
                                />
                            <h5>Dental Department</h5>
                            <p class="text-muted small">123 Main St, California, USA</p>
                            <span class="badge bg-primary mb-2">12 Doctors</span>
                            <ul class="list-unstyled small">
                                <li>✔ Emergency</li>
                                <li>✔ Laboratory</li>
                                <li>✔ Dental</li>
                            </ul>
                        </div>
                    </div>

                    <!-- Repeat similar cards -->
                    <div class="col-md-4">
                        <div class="department-card">
                            <img
                                src="https://images.unsplash.com/photo-1516549655169-df83a0774514?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
                                class="img-fluid mb-3"
                                alt="Surgical"
                                />
                            <h5>Surgical Department</h5>
                            <p class="text-muted small">123 Main St, California, USA</p>
                            <span class="badge bg-primary mb-2">10 Doctors</span>
                            <ul class="list-unstyled small">
                                <li>✔ Emergency</li>
                                <li>✔ Laboratory</li>
                                <li>✔ Dental</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="department-card">
                            <img
                                src="https://images.unsplash.com/photo-1453847668862-487637052f8a?q=80&w=2076&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D"
                                class="img-fluid mb-3"
                                alt="Neurological"
                                />
                            <h5>Neurological Department</h5>
                            <p class="text-muted small">123 Main St, California, USA</p>
                            <span class="badge bg-primary mb-2">17 Doctors</span>
                            <ul class="list-unstyled small">
                                <li>✔ Emergency</li>
                                <li>✔ Laboratory</li>
                                <li>✔ Dental</li>
                            </ul>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="department-card">
                            <img
                                src="https://plus.unsplash.com/premium_photo-1676325102413-f60b77fc1566?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8b3B0aGFsbW9sb2dpY2FsJTIwZGVwYXJ0bWVudHN8ZW58MHx8MHx8fDA%3D"
                                class="img-fluid mb-3"
                                alt="Ophthalmological"
                                />
                            <h5>Ophthalmological Department</h5>
                            <p class="text-muted small">123 Main St, California, USA</p>
                            <span class="badge bg-primary mb-2">11 Doctors</span>
                            <ul class="list-unstyled small">
                                <li>✔ Emergency</li>
                                <li>✔ Laboratory</li>
                                <li>✔ Dental</li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Laboratory Test Section -->
        <section class="lab-section">
            <div class="container">
                <h4 class="text-center mb-5 fw-bold text-uppercase">Laboratory Test</h4>
                <div class="row">
                    <div class="col-md-6">
                        <div class="lab-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <h6 class="fw-bold">
                                    Tummy Tuck <span class="badge bg-primary">$99.00</span>
                                </h6>
                                <button
                                    class="btn btn-sm"
                                    type="button"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#tummyDesc"
                                    aria-expanded="false"
                                    aria-controls="tummyDesc"
                                    >
                                    <span class="badge bg-primary collapsed">+</span
                                    ><span class="badge bg-primary expanded d-none">-</span>
                                </button>
                            </div>

                            <div class="collapse" id="tummyDesc">
                                <div class="card-body">
                                    When she reached the first hills of the Italic Mountains, she
                                    had a last view back on the skyline...
                                </div>
                            </div>
                        </div>

                        <div class="lab-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <h6 class="fw-bold">
                                    Liposuction <span class="badge bg-primary">$99.00</span>
                                </h6>
                                <button
                                    class="btn btn-sm"
                                    type="button"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#lipoDesc"
                                    aria-expanded="false"
                                    aria-controls="lipoDesc"
                                    >
                                    <span class="badge bg-primary collapsed">+</span
                                    ><span class="badge bg-primary expanded d-none">-</span>
                                </button>
                            </div>
                            <div class="collapse" id="lipoDesc">
                                <div class="card-body">
                                    When she reached the first hills of the Italic Mountains, she
                                    had a last view back on the skyline...
                                </div>
                            </div>
                        </div>

                        <div class="lab-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <h6 class="fw-bold">
                                    Cosmetic Surgery
                                    <span class="badge bg-primary">$99.00</span>
                                </h6>
                                <button
                                    class="btn btn-sm"
                                    type="button"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#cosDesc"
                                    aria-expanded="false"
                                    aria-controls="cosDesc"
                                    >
                                    <span class="badge bg-primary collapsed">+</span
                                    ><span class="badge bg-primary expanded d-none">-</span>
                                </button>
                            </div>
                            <div class="collapse" id="cosDesc">
                                <div class="card-body">
                                    When she reached the first hills of the Italic Mountains, she
                                    had a last view back on the skyline...
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="lab-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <h6 class="fw-bold">
                                    Facial Reconstruction
                                    <span class="badge bg-primary">$99.00</span>
                                </h6>
                                <button
                                    class="btn btn-sm"
                                    type="button"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#facDesc"
                                    aria-expanded="false"
                                    aria-controls="facDesc"
                                    >
                                    <span class="badge bg-primary collapsed">+</span
                                    ><span class="badge bg-primary expanded d-none">-</span>
                                </button>
                            </div>
                            <div class="collapse" id="facDesc">
                                <div class="card-body">
                                    When she reached the first hills of the Italic Mountains, she
                                    had a last view back on the skyline...
                                </div>
                            </div>
                        </div>
                        <div class="lab-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <h6 class="fw-bold">
                                    Breast Implants     
                                    <span class="badge bg-primary">$99.00</span>
                                </h6>
                                <button
                                    class="btn btn-sm"
                                    type="button"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#breDesc"
                                    aria-expanded="false"
                                    aria-controls="breDesc"
                                    >
                                    <span class="badge bg-primary collapsed">+</span
                                    ><span class="badge bg-primary expanded d-none">-</span>
                                </button>
                            </div>
                            <div class="collapse" id="breDesc">
                                <div class="card-body">
                                    When she reached the first hills of the Italic Mountains, she
                                    had a last view back on the skyline...
                                </div>
                            </div>
                        </div>
                        <div class="lab-card">
                            <div class="d-flex justify-content-between align-items-center">
                                <h6 class="fw-bold">
                                    Ear Pinning <span class="badge bg-primary">$99.00</span>
                                </h6>
                                <button
                                    class="btn btn-sm"
                                    type="button"
                                    data-bs-toggle="collapse"
                                    data-bs-target="#earDesc"
                                    aria-expanded="false"
                                    aria-controls="earDesc"
                                    >
                                    <span class="badge bg-primary collapsed">+</span
                                    ><span class="badge bg-primary expanded d-none">-</span>
                                </button>
                            </div>
                            <div class="collapse" id="earDesc">
                                <div class="card-body">
                                    When she reached the first hills of the Italic Mountains, she
                                    had a last view back on the skyline...
                                </div>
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
                        <img
                            src="https://randomuser.me/api/portraits/men/1.jpg"
                            class="img-fluid rounded-circle mb-2"
                            />
                        <h6>Aldin Powell</h6>
                        <p>Cardiologist</p>
                    </div>
                    <div class="col-md-3">
                        <img
                            src="https://randomuser.me/api/portraits/men/2.jpg"
                            class="img-fluid rounded-circle mb-2"
                            />
                        <h6>Aldin Powell</h6>
                        <p>Surgeon</p>
                    </div>
                    <div class="col-md-3">
                        <img
                            src="https://randomuser.me/api/portraits/women/3.jpg"
                            class="img-fluid rounded-circle mb-2"
                            />
                        <h6>Aldin Powell</h6>
                        <p>Pediatrician</p>
                    </div>
                    <div class="col-md-3">
                        <img
                            src="https://randomuser.me/api/portraits/men/4.jpg"
                            class="img-fluid rounded-circle mb-2"
                            />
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
                            <img
                                src="https://source.unsplash.com/400x300/?hospital,technology"
                                class="card-img-top"
                                />
                            <div class="card-body">
                                <h5 class="card-title">New Technology Facilities</h5>
                                <p class="card-text">
                                    A small river named Duden flows by their place...
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <img
                                src="https://source.unsplash.com/400x300/?hospital,building"
                                class="card-img-top"
                                />
                            <div class="card-body">
                                <h5 class="card-title">New Infrastructure</h5>
                                <p class="card-text">
                                    Separated they live in Bookmarksgrove...
                                </p>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card">
                            <img
                                src="https://source.unsplash.com/400x300/?hospital,nurse"
                                class="card-img-top"
                                />
                            <div class="card-body">
                                <h5 class="card-title">Staff Training Programs</h5>
                                <p class="card-text">
                                    Even the all-powerful Pointing has no control...
                                </p>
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

        <script>
            document
                    .querySelectorAll('[data-bs-toggle="collapse"]')
                    .forEach((btn) => {
                        btn.addEventListener("click", () => {
                            const expanded = btn.getAttribute("aria-expanded") === "true";
                            btn
                                    .querySelector(".collapsed")
                                    .classList.toggle("d-none", expanded);
                            btn
                                    .querySelector(".expanded")
                                    .classList.toggle("d-none", !expanded);
                        });
                    });
        </script>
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

