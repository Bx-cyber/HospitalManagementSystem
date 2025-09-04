/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.entity;

import java.time.LocalDateTime;

/**
 *
 * @author Bx
 */
public class Admin {
    
    private int id;
    private String firstName;
    private String lastName;
    private String email;
    private String password;
    private String gender;
    private LocalDateTime last_seen;

    public Admin() {
        super();
    }

    public Admin(int id, String firstName, String lastName, String email, String password, String gender) {
        super();
        this.id = id;
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.password = password;
        this.gender = gender;
    }

    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }
    
    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
    
    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }
    
    public LocalDateTime getLastSeen(){
        return last_seen;
    }
    
    public void setLastSeen(LocalDateTime last_seen){
        this.last_seen = last_seen;
    }
    
    
}
