/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.dao;

/**
 *
 * @author Bx
 */
import com.entity.Admin;
import com.entity.Doctor;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.entity.User;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.sql.*;

public class UserDao {

    private Connection con;

    public UserDao(Connection con) {
        super();

        this.con = con;

    }

    public boolean register(User u) {

        boolean f = false;

        try {
            String sql = "insert into user(firstname,lastname,email,password,gender) values(?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getFirstName());
            ps.setString(2, u.getLastName());
            ps.setString(3, u.getEmail());
            ps.setString(4, u.getPassword());
            ps.setString(5, u.getGender());

            int i = ps.executeUpdate();

            if (i == 1) {

                f = true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return f;

    }

    public User login(String em, String psw) {

        User u = null;

        try {
            String sql = "select * from user where email=?  and password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, em);
            ps.setString(2, psw);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                u = new User();
                u.setId(rs.getInt(1));
                u.setFirstName(rs.getString(2));
                u.setLastName(rs.getString(3));
                u.setEmail(rs.getString(4));
                u.setPassword(rs.getString(5));
                u.setGender(rs.getString(6));

                String updateLastSeenSQL = "UPDATE user SET last_seen = ? WHERE id = ?";
                PreparedStatement pss = con.prepareStatement(updateLastSeenSQL);

                LocalDateTime now = LocalDateTime.now();
                pss.setTimestamp(1, Timestamp.valueOf(now));
                pss.setInt(2, u.getId());
                pss.executeUpdate();

            }
        } catch (Exception e) {
            e.printStackTrace();
        } 
        

        return u;
    }

    // ===== Doctor Login =====
    public Doctor loginDoctor(String em, String psw) {
        Doctor d = null;
        try {
            String sql = "SELECT * FROM doctor WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, em);
            ps.setString(2, psw);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                d = new Doctor();
                d.setId(rs.getInt(1));
                d.setFirstName(rs.getString(2));
                d.setLastName(rs.getString(3));
                d.setEmail(rs.getString(4));
                d.setPassword(rs.getString(5));
                d.setGender(rs.getString(6));

                String updateLastSeenSQL = "UPDATE doctor SET last_seen = ? WHERE id = ?";
                PreparedStatement pss = con.prepareStatement(updateLastSeenSQL);

                LocalDateTime now = LocalDateTime.now();
                pss.setTimestamp(1, Timestamp.valueOf(now));
                pss.setInt(2, d.getId());
                pss.executeUpdate();

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return d;
    }

    // ===== Admin Login =====
    public Admin loginAdmin(String em, String psw) {
        Admin a = null;
        try {
            String sql = "SELECT * FROM admin WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, em);
            ps.setString(2, psw);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                a = new Admin();
                a.setId(rs.getInt(1));
                a.setFirstName(rs.getString(2));
                a.setLastName(rs.getString(3));
                a.setEmail(rs.getString(4));
                a.setPassword(rs.getString(5));
                a.setGender(rs.getString(6));

                String updateLastSeenSQL = "UPDATE admin SET last_seen = ? WHERE id = ?";
                PreparedStatement pss = con.prepareStatement(updateLastSeenSQL);

                LocalDateTime now = LocalDateTime.now();
                pss.setTimestamp(1, Timestamp.valueOf(now));
                pss.setInt(2, a.getId());
                pss.executeUpdate();

            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return a;
    }

}
