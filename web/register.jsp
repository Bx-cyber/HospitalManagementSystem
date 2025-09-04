<%-- 
    Document   : register
    Created on : 7 Aug 2025, 7:40:59 pm
    Author     : Bx
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Hospital Management System</title>
        <link rel="stylesheet" href="style.css">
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

        <nav class="navbar navbar-dark bg-primary">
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
        </nav>

        <div class="container">
            <div class="login-box">
                <h2 class="text-center">User Registration</h2>
                <c:if test="${not empty sucMsg }">
                    <p class="text-center text-success fs-3">${sucMsg}</p>
                    <c:remove var="sucMsg" scope="session"/>
                </c:if>

                <c:if test="${not empty errorMsg }">
                    <p class="text-center text-danger fs-3">${errorMsg}</p>
                    <c:remove var="errorMsg" scope="session"/>
                </c:if>
                <form action="UserRegister" method="post" name="signup" onsubmit="return valid()">
                    <div class="input-box">
                        <i class="fas fa-person"></i>
                        <input type="text" name="firstName" placeholder="First Name" required />
                    </div>
                    <div class="input-box">
                        <i class="fas fa-person"></i>
                        <input type="text" name="lastName" placeholder="Last Name" required />
                    </div>

                    <div class="input-box">
                        <i class="fas fa-envelope"></i>
                        <input type="email" name="email" placeholder="Email" required />
                    </div>

                    <div class="input-box">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password" placeholder="Password" required />
                    </div>

                    <div class="input-box">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="confirmPassword" placeholder="Confirm Password" required />
                    </div>
                    <tr>
                        <td>Gender:</td>
                        <td>
                            <input type="radio" name="gender" value="Male" checked/> Male
                            <input type="radio" name="gender" value="Female" checked/> Female
                        </td>
                    </tr>
                    
                    <button type="submit" class="signin-btn">Register</button>

                </form>
                <p class="login-link">Already have an account? <a href="index.jsp">Log-in</a></p>
            </div>
        </div>

        <script>
            function valid()
            {
                if (document.signup.password.value !== document.signup.confirmPassword.value)
                {
                    alert("Password and Confirm Password Field do not match  !!");
                    document.signup.confirmPassword.focus();
                    return false;
                }
                return true;
            }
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


    </body>
</html>
