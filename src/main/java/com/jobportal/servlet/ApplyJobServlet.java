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

@WebServlet("/applyJob")
public class ApplyJobServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html");

        try {

            String email = request.getParameter("email");

            String resume = request.getParameter("resume");

            String jobIdStr = request.getParameter("jobId");

            System.out.println("JOB ID = " + jobIdStr);

            int jobId = Integer.parseInt(jobIdStr);

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO applications(user_email,job_id,resume,status) VALUES(?,?,?,?)"
            );

            ps.setString(1, email);
            ps.setInt(2, jobId);
            ps.setString(3, resume);
            ps.setString(4, "Pending");

            int row = ps.executeUpdate();

            if(row > 0) {

                response.getWriter().println(
                    "<h2>Application Submitted Successfully!</h2>"
                );

            } else {

                response.getWriter().println(
                    "<h2>Application Failed</h2>"
                );
            }

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(
                "<h2>ERROR OCCURRED:</h2>"
            );

            response.getWriter().println(e);
        }
    }
}