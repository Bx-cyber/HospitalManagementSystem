/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.doctor.servlet;

import com.dao.DoctorDao;
import com.db.DBConnect;
import com.entity.Doctor;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 *
 * @author Bx
 */
public class DoctorServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String firstName = request.getParameter("firstname");
            
            String lastName = request.getParameter("lastname");

            String email = request.getParameter("email");
            
            String gender = request.getParameter("gender");
            
            String role = request.getParameter("role");

            Doctor d = new Doctor(firstName, lastName, email, gender, role);

            DoctorDao dao = new DoctorDao(DBConnect.getConn());

            HttpSession session = request.getSession();

            boolean f = dao.register(d);
            if (f) {
                session.setAttribute("alertMssg", "Doctor Is Added Successfully!");
            } else {
                session.setAttribute("alertMssg", "Unsuccessful!");

            }

            response.sendRedirect("addDoctor.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
