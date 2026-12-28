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

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        // Validate input
        if (name == null || email == null ||
            phone == null || password == null) {

            response.sendRedirect("register.jsp?error=missing");
            return;
        }

        name = name.trim();
        email = email.trim().toLowerCase();
        phone = phone.trim();

        if (name.isEmpty() || email.isEmpty() ||
            phone.isEmpty() || password.isEmpty()) {

            response.sendRedirect("register.jsp?error=empty");
            return;
        }

        if (!email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
            response.sendRedirect("register.jsp?error=email");
            return;
        }

        if (!phone.matches("[0-9]{10}")) {
            response.sendRedirect("register.jsp?error=phone");
            return;
        }

        if (password.length() < 8) {
            response.sendRedirect("register.jsp?error=password");
            return;
        }

        if (confirmPassword != null &&
            !password.equals(confirmPassword)) {

            response.sendRedirect("register.jsp?error=mismatch");
            return;
        }

        String checkSql =
                "SELECT id FROM users WHERE email = ?";

        String insertSql =
                "INSERT INTO users (name, email, phone, password) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection()) {

            // Check existing email
            try (PreparedStatement check =
                    con.prepareStatement(checkSql)) {

                check.setString(1, email);

                try (ResultSet rs = check.executeQuery()) {

                    if (rs.next()) {
                        response.sendRedirect(
                                "register.jsp?error=exists");
                        return;
                    }
                }
            }

            // Register new user
            try (PreparedStatement ps =
                    con.prepareStatement(insertSql)) {

                ps.setString(1, name);
                ps.setString(2, email);
                ps.setString(3, phone);
                ps.setString(4, password);

                int result = ps.executeUpdate();

                if (result > 0) {

                    response.sendRedirect(
                            "login.jsp?success=registered");

                } else {

                    response.sendRedirect(
                            "register.jsp?error=failed");
                }
            }

        } catch (SQLException ex) {

    ex.printStackTrace();

    response.setContentType("text/html;charset=UTF-8");

    response.getWriter().println(
        "<h2>VoltGo Database Error</h2>");

    response.getWriter().println(
        "<p>" + ex.getMessage() + "</p>");
}
    }
}
