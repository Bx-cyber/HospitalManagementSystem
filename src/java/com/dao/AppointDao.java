/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.dao;

import com.entity.Appoint;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

/**
 *
 * @author Bx
 */
public class AppointDao {
    private Connection con;

    public AppointDao(Connection con) {
        super();

        this.con = con;

    }
    
    public boolean register(Appoint u) {

        boolean f = false;

        try {
            String sql = "insert into appointments(name,email,date,time,description,status) values(?,?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, u.getFullName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getDate());
            ps.setString(4, u.getTime());
            ps.setString(5, u.getMessage());
            ps.setInt(6, u.getStatus());
            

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
