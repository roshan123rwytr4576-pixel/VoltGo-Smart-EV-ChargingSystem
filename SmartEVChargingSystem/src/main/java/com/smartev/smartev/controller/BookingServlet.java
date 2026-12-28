package com.smartev.controller;
import com.smartev.util.DBConnection;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.Time;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("email") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = (String) session.getAttribute("email");
        String name = (String) session.getAttribute("name");

        String station = request.getParameter("station");
        String connector = request.getParameter("connector");
        String vehicle = request.getParameter("vehicle");
        String vehicleNumber = request.getParameter("vehicleNumber");
        String bookingDate = request.getParameter("bookingDate");
        String bookingTime = request.getParameter("bookingTime");

        try {

            int duration = Integer.parseInt(
                    request.getParameter("duration"));

            BigDecimal units = new BigDecimal(
                    request.getParameter("units"));

            if (duration < 1 || duration > 4 ||
                units.compareTo(BigDecimal.ONE) < 0 ||
                units.compareTo(new BigDecimal("150")) > 0) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid charging duration or energy.");
                return;
            }

            BigDecimal rate;

            switch (station) {

                case "VoltGo City Charge":
                    rate = new BigDecimal("15");
                    break;

                case "VoltGo Highway Hub":
                    rate = new BigDecimal("20");
                    break;

                case "VoltGo Eco Point":
                    rate = new BigDecimal("16");
                    break;

                case "VoltGo Green Hub":
                    rate = new BigDecimal("18");
                    break;

                default:
                    response.sendError(
                            HttpServletResponse.SC_BAD_REQUEST,
                            "Invalid station selected.");
                    return;
            }

            BigDecimal total = units.multiply(rate);

            String sql = "INSERT INTO bookings "
                    + "(user_email, user_name, station, connector, vehicle, "
                    + "vehicle_number, booking_date, booking_time, duration, "
                    + "units, rate, total_amount, status) "
                    + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);
                ps.setString(2, name);
                ps.setString(3, station);
                ps.setString(4, connector);
                ps.setString(5, vehicle);
                ps.setString(6, vehicleNumber);
                ps.setDate(7, Date.valueOf(bookingDate));
                ps.setTime(8, Time.valueOf(bookingTime));
                ps.setInt(9, duration);
                ps.setBigDecimal(10, units);
                ps.setBigDecimal(11, rate);
                ps.setBigDecimal(12, total);
                ps.setString(13, "CONFIRMED");

                int result = ps.executeUpdate();

                if (result > 0) {

                    session.setAttribute(
                            "bookingMessage",
                            "Your charging booking was confirmed successfully!");

                    response.sendRedirect("my-bookings.jsp");

                } else {

                    response.sendError(
                            HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                            "Booking could not be saved.");
                }
            }

        } catch (IllegalArgumentException | SQLException ex) {

            log("VoltGo booking error", ex);

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to complete booking. Please check your details.");
        }
    }
}
