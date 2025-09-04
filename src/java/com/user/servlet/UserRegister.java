/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.user.servlet;

import com.dao.UserDao;
import com.db.DBConnect;
import com.encrypt.PasswordUtil;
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
public class UserRegister extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String firstName = request.getParameter("firstName");

            String lastName = request.getParameter("lastName");

            String email = request.getParameter("email");

            String password = request.getParameter("password");
            
            String hashedPassword = PasswordUtil.hashPassword(password);

            String gender = request.getParameter("gender");

            User u = new User(firstName, lastName, email, hashedPassword, gender);

            UserDao dao = new UserDao(DBConnect.getConn());

            HttpSession session = request.getSession();

            boolean f = dao.register(u);
            if (f) {
                session.setAttribute("sucMsg", "Registered Sucessfully");
                response.sendRedirect("register.jsp");

            } else {
                session.setAttribute("errorMsg", "Register Unsucessful");
                response.sendRedirect("register.jsp");

            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

}
