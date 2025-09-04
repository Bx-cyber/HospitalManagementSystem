/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.dao;

import com.entity.Doctor;
import java.sql.Connection;
import java.sql.PreparedStatement;

/**
 *
 * @author Bx
 */
public class DoctorDao {
    private Connection con;

    public DoctorDao(Connection con) {
        super();

        this.con = con;

    }
    
    public boolean register(Doctor u) {

        boolean f = false;

        try {
            String sql = "insert into doctor(firstname,lastname,email,password,gender,role) values(?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getFirstName());
            ps.setString(2, u.getLastName());
            ps.setString(3, u.getEmail());
            ps.setString(4, u.getPassword());
            ps.setString(5, u.getGender());
            ps.setString(6, u.getRole());
            

            int i = ps.executeUpdate();

            if (i == 1) {

                f = true;
            }

        } catch (Exception e) {

            e.printStackTrace();
        }
        return f;

    }
    
}
