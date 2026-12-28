
<%@ page import="java.sql.*" %>
<%@ page import="com.smartev.util.DBConnection" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
    String email = (String) session.getAttribute("email");
    String name = (String) session.getAttribute("name");

    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String message = (String) session.getAttribute("bookingMessage");
    session.removeAttribute("bookingMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>VoltGo | My Bookings</title>

<style>
*{box-sizing:border-box;margin:0;padding:0}
body{background:#080b08;color:#f3f8ef;font-family:Arial,sans-serif}
nav{padding:22px 7%;border-bottom:1px solid #273027;display:flex;justify-content:space-between}
.logo{color:#b5ff35;font-size:25px;font-weight:bold;text-decoration:none}
nav a{color:#b5ff35;text-decoration:none}
.container{max-width:1150px;margin:auto;padding:55px 25px}
h1{font-size:40px;margin-bottom:12px}
h1 span{color:#b5ff35}
.subtitle{color:#8d9b8b;margin-bottom:35px}
.success{background:#172417;border:1px solid #426b31;color:#b5ff35;padding:17px;border-radius:12px;margin-bottom:25px}
.table-wrap{overflow-x:auto;background:#111611;border:1px solid #273027;border-radius:18px}
table{width:100%;border-collapse:collapse;min-width:800px}
th,td{padding:18px;text-align:left;border-bottom:1px solid #273027;font-size:14px}
th{color:#b5ff35;background:#151c15}
td{color:#c7d2c3}
.status{color:#b5ff35;background:#1c2b17;padding:7px 12px;border-radius:20px;font-size:12px}
.empty{padding:45px;text-align:center;color:#8d9b8b}
.btn{display:inline-block;margin-top:25px;background:#b5ff35;color:#111;padding:14px 22px;border-radius:10px;text-decoration:none;font-weight:bold}
</style>
</head>

<body>
<nav class="navbar">
    <a href="index.jsp" class="logo">VoltGo.</a>

    <div class="nav-actions">
        <a href="dashboard.jsp" class="dashboard-btn">← Dashboard</a>

        <a href="LogoutServlet" class="logout-btn">
            ↪ Logout
        </a>
    </div>
</nav>

<div class="container">
    <h1>My <span>Bookings.</span></h1>
    <p class="subtitle">Hello <%= name == null ? "EV Driver" : name %> — here is your charging history.</p>

    <% if (message != null) { %>
        <div class="success">⚡ <%= message %></div>
    <% } %>

    <div class="table-wrap">
    <table>
        <thead>
            <tr>
                <th>Booking ID</th>
                <th>Station</th>
                <th>Vehicle</th>
                <th>Connector</th>
                <th>Date</th>
                <th>Time</th>
                <th>Energy</th>
                <th>Amount</th>
                <th>Status</th>
            </tr>
        </thead>
        <tbody>
        <%
            boolean found = false;

            String sql = "SELECT * FROM bookings WHERE user_email=? ORDER BY created_at DESC";

            try (Connection con = DBConnection.getConnection();
                 PreparedStatement ps = con.prepareStatement(sql)) {

                ps.setString(1, email);

                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        found = true;
        %>
            <tr>
                <td>#VG<%= rs.getInt("id") %></td>
                <td><%= rs.getString("station") %></td>
                <td>
                    <%= rs.getString("vehicle") %><br>
                    <small><%= rs.getString("vehicle_number") %></small>
                </td>
                <td><%= rs.getString("connector") %></td>
                <td><%= rs.getDate("booking_date") %></td>
                <td><%= rs.getTime("booking_time") %></td>
                <td><%= rs.getBigDecimal("units") %> kWh</td>
                <td>₹<%= rs.getBigDecimal("total_amount") %></td>
                <td><span class="status"><%= rs.getString("status") %></span></td>
            </tr>
        <%
                    }
                }
            } catch (SQLException e) {
                application.log("Error loading VoltGo bookings", e);
        %>
            <tr>
                <td colspan="9">Unable to load booking history. Please try again later.</td>
            </tr>
        <%
            }

            if (!found) {
        %>
            <tr>
                <td colspan="9">
                    <div class="empty">
                        <h3>No bookings yet ⚡</h3>
                        <p>Your charging reservations will appear here.</p>
                        <a href="booking.jsp" class="btn">Book a Charging Slot</a>
                    </div>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
    </div>

    <a href="booking.jsp" class="btn">+ New Booking</a>
</div>

</body>
</html>
