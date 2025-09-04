/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.appoint.servlet;

import com.dao.AppointDao;
import com.db.DBConnect;
import com.entity.Appoint;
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
public class AppointServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String fullName = request.getParameter("name");

            String email = request.getParameter("email");

            String date = request.getParameter("date");

            String time = request.getParameter("time");

            String message = request.getParameter("message");

            int status = 1;

            Appoint u = new Appoint(fullName, email, date, time, message, status);

            AppointDao dao = new AppointDao(DBConnect.getConn());

            HttpSession session = request.getSession();

            boolean f = dao.register(u);
            if (f) {
                session.setAttribute("alertMsg", "Appointment Successful!");
            } else {
                session.setAttribute("alertMsg", "Appointment Unsuccessful!");

            }

            response.sendRedirect("userdashboard.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }

    }

}
