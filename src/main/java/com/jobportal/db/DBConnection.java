package com.jobportal.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            System.out.println("Driver Loaded Successfully");

            con = DriverManager.getConnection(
                "jdbc:mysql://127.0.0.1:3306/jobportal?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root",
                "stuti"
            );

            if(con != null) {
                System.out.println("Database Connected Successfully");
            } else {
                System.out.println("Connection is NULL");
            }

        } catch(Exception e) {

            System.out.println("DATABASE CONNECTION ERROR:");
            e.printStackTrace();
        }

        return con;
    }
}