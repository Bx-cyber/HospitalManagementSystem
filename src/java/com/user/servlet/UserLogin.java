/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.user.servlet;

import com.dao.UserDao;
import com.db.DBConnect;
import com.entity.Admin;
import com.entity.Doctor;
import com.entity.User;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author Bx
 */
public class UserLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
     

        HttpSession session = request.getSession();
        UserDao dao = new UserDao(DBConnect.getConn());

        if ("user".equalsIgnoreCase(role)) {
            User user = dao.login(email, password);
            if (user != null) {
                session.setAttribute("userObj", user);
                response.sendRedirect("userdashboard.jsp");
            } else {
                session.setAttribute("errorMsg", "Invalid email or password for User");
                response.sendRedirect("index.jsp");
            }
        } else if ("doctor".equalsIgnoreCase(role)) {
            Doctor doctor = dao.loginDoctor(email, password);
            if (doctor != null) {
                session.setAttribute("doctorObj", doctor);
                session.setAttribute("doctorEmail", email);
                session.setAttribute("doctorName", doctor.getFirstName());
                response.sendRedirect("doctordashboard.jsp");
            } else {
                session.setAttribute("errorMsg", "Invalid email or password for Doctor");
                response.sendRedirect("index.jsp");
            }
        } else if ("admin".equalsIgnoreCase(role)) {
            Admin admin = dao.loginAdmin(email, password);
            int id = admin.getId();
            if (admin != null) {
                session.setAttribute("adminObj", admin);
                session.setAttribute("adminStatus", "Active");
                session.setAttribute("adminId", id);
                response.sendRedirect("admindashboard.jsp");
            } else {
                session.setAttribute("errorMsg", "Invalid email or password for Admin");
                response.sendRedirect("index.jsp");
            }
        } else {
            session.setAttribute("errorMsg", "Invalid role selected");
            response.sendRedirect("index.jsp");
        }
    }

}
