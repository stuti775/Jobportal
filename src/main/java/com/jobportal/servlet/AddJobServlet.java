package com.jobportal.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.jobportal.db.DBConnection;

@WebServlet("/addJob")
public class AddJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String salary = request.getParameter("salary");
        String description = request.getParameter("description");

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO jobs(title,company,location,salary,description) VALUES(?,?,?,?,?)"
            );

            ps.setString(1, title);
            ps.setString(2, company);
            ps.setString(3, location);
            ps.setString(4, salary);
            ps.setString(5, description);

            int row = ps.executeUpdate();

            if(row > 0) {

                response.sendRedirect("admin/adminDashboard.jsp");

            } else {

                response.sendRedirect("admin/addJob.jsp");
            }

        } catch(Exception e) {

            e.printStackTrace();
        }
    }
}