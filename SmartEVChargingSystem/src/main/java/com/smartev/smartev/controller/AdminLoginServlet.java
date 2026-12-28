package com.smartev.controller;

import com.smartev.util.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (username == null || password == null
                || username.trim().isEmpty()
                || password.trim().isEmpty()) {

            response.sendRedirect("admin-login.jsp?error=empty");
            return;
        }

        String sql = "SELECT id, username FROM admins "
                   + "WHERE username=? AND password=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, username.trim());
            ps.setString(2, password);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    HttpSession session = request.getSession(true);

                    session.setAttribute("adminLoggedIn", true);
                    session.setAttribute("adminId", rs.getInt("id"));
                    session.setAttribute("adminUsername",
                                         rs.getString("username"));

                    session.setMaxInactiveInterval(30 * 60);

                    response.sendRedirect("AdminUsersServlet");

                } else {
                    response.sendRedirect("admin-login.jsp?error=invalid");
                }
            }

        } catch (SQLException e) {

            e.printStackTrace();

            response.sendError(
                HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                "Admin login database error"
            );
        }
    }
}