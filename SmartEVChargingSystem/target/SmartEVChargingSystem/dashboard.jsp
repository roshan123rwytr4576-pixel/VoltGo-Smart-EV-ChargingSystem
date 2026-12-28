
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.smartev.util.DBConnection" %>

<%
    String email = (String) session.getAttribute("email");
    String name = (String) session.getAttribute("name");

    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (name == null) {
        name = "EV Driver";
    }

    int bookingCount = 0;
    int confirmedCount = 0;
    double totalEnergy = 0;
    double totalSpent = 0;

    String statsSQL =
        "SELECT COUNT(*) AS total_bookings, " +
        "COALESCE(SUM(units),0) AS total_energy, " +
        "COALESCE(SUM(total_amount),0) AS total_spent, " +
        "COALESCE(SUM(CASE WHEN status='CONFIRMED' THEN 1 ELSE 0 END),0) AS confirmed " +
        "FROM bookings WHERE user_email=?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(statsSQL)) {

        ps.setString(1, email);

        try (ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                bookingCount = rs.getInt("total_bookings");
                totalEnergy = rs.getDouble("total_energy");
                totalSpent = rs.getDouble("total_spent");
                confirmedCount = rs.getInt("confirmed");
            }
        }
    } catch (SQLException e) {
        application.log("VoltGo dashboard statistics error", e);
    }

    String recentSQL =
        "SELECT id, station, booking_date, booking_time, units, " +
        "total_amount, status FROM bookings " +
        "WHERE user_email=? ORDER BY created_at DESC LIMIT 5";
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>VoltGo | User Dashboard</title>

<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Space+Grotesk:wght@500;600;700&display=swap" rel="stylesheet">

<style>

:root {
    --green: #b5ff35;
    --green2: #7de522;
    --bg: #080b08;
    --card: #111611;
    --border: #273027;
    --text: #f3f8ef;
    --muted: #8d9b8b;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Inter', sans-serif;
    background: var(--bg);
    color: var(--text);
    min-height: 100vh;
    background-image:
        radial-gradient(circle at 15% 10%, rgba(181,255,53,.07), transparent 30%),
        radial-gradient(circle at 90% 90%, rgba(125,229,34,.04), transparent 30%);
}

a {
    text-decoration: none;
    color: inherit;
}

/* NAVBAR */

.navbar {
    height: 80px;
    padding: 0 7%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: rgba(8,11,8,.94);
    border-bottom: 1px solid var(--border);
    position: sticky;
    top: 0;
    z-index: 100;
    backdrop-filter: blur(15px);
}

.logo {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 27px;
    font-weight: 700;
    color: var(--green);
    letter-spacing: -1px;
}

.logo span {
    color: white;
}

.nav-links {
    display: flex;
    gap: 28px;
    align-items: center;
}

.nav-links a {
    color: #a8b4a4;
    font-size: 13px;
    transition: .3s;
}

.nav-links a:hover,
.nav-links a.active {
    color: var(--green);
}

.user-profile {
    display: flex;
    gap: 12px;
    align-items: center;
    background: #151d15;
    border: 1px solid #303b30;
    border-radius: 30px;
    padding: 9px 15px;
}

.avatar {
    width: 32px;
    height: 32px;
    display: grid;
    place-items: center;
    background: var(--green);
    color: #10170a;
    font-weight: 800;
    border-radius: 50%;
}

.user-profile span {
    font-size: 13px;
    color: var(--green);
}

/* MAIN */

.container {
    max-width: 1350px;
    margin: auto;
    padding: 45px 30px 75px;
}

.welcome {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    margin-bottom: 40px;
    animation: fadeUp .7s ease;
}

.welcome .tag {
    color: var(--green);
    font-size: 11px;
    font-weight: 800;
    letter-spacing: 3px;
    margin-bottom: 15px;
}

.welcome h1 {
    font-family: 'Space Grotesk', sans-serif;
    font-size: clamp(32px, 5vw, 50px);
    letter-spacing: -2px;
}

.welcome h1 span {
    color: var(--green);
}

.welcome p {
    color: var(--muted);
    font-size: 14px;
    margin-top: 13px;
}

.welcome-actions {
    display: flex;
    gap: 12px;
    flex-wrap: wrap;
}

.btn {
    display: inline-flex;
    justify-content: center;
    align-items: center;
    padding: 15px 22px;
    border-radius: 12px;
    font-size: 13px;
    font-weight: 800;
    transition: .3s;
}

.btn-green {
    background: var(--green);
    color: #10170a;
    box-shadow: 0 5px 20px rgba(181,255,53,.1);
}

.btn-green:hover {
    background: #caff70;
    transform: translateY(-3px);
    box-shadow: 0 10px 30px rgba(181,255,53,.2);
}

.btn-dark {
    border: 1px solid #354235;
    background: #121812;
    color: #e8f1e4;
}

.btn-dark:hover {
    border-color: var(--green);
    color: var(--green);
    transform: translateY(-3px);
}

/* STAT CARDS */

.stats-grid {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
    margin-bottom: 40px;
}

.stat-card {
    background: linear-gradient(145deg, #141a14, #0d110d);
    border: 1px solid var(--border);
    padding: 25px;
    border-radius: 20px;
    position: relative;
    overflow: hidden;
    transition: .3s;
    animation: fadeUp .8s ease;
}

.stat-card:hover {
    transform: translateY(-6px);
    border-color: #6a9147;
    box-shadow: 0 15px 35px rgba(0,0,0,.25);
}

.stat-card::after {
    content: "";
    position: absolute;
    width: 100px;
    height: 100px;
    background: rgba(181,255,53,.05);
    border-radius: 50%;
    right: -30px;
    top: -30px;
}

.stat-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.stat-icon {
    width: 45px;
    height: 45px;
    display: grid;
    place-items: center;
    border-radius: 14px;
    background: rgba(181,255,53,.09);
    border: 1px solid rgba(181,255,53,.18);
    font-size: 22px;
}

.stat-label {
    color: var(--muted);
    font-size: 12px;
    margin-top: 22px;
}

.stat-value {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 32px;
    font-weight: 700;
    margin-top: 8px;
    color: var(--green);
}

.stat-footer {
    font-size: 11px;
    color: #81907d;
    margin-top: 10px;
}

/* CONTENT GRID */

.content-grid {
    display: grid;
    grid-template-columns: 1.7fr 1fr;
    gap: 25px;
    align-items: start;
}

.panel {
    background: linear-gradient(145deg, #121812, #0d110d);
    border: 1px solid var(--border);
    border-radius: 20px;
    padding: 28px;
    animation: fadeUp .9s ease;
}

.panel-heading {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
    gap: 15px;
}

.panel-heading h2 {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 21px;
}

.panel-heading p {
    font-size: 12px;
    color: var(--muted);
    margin-top: 6px;
}

.view-all {
    font-size: 12px;
    color: var(--green);
}

/* TABLE */

.table-wrap {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
    min-width: 570px;
}

th {
    font-size: 11px;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: #879586;
    text-align: left;
    padding: 15px 10px;
    border-bottom: 1px solid var(--border);
}

td {
    padding: 18px 10px;
    border-bottom: 1px solid #202720;
    font-size: 12px;
    color: #d5dfd1;
}

td small {
    display: block;
    color: var(--muted);
    margin-top: 6px;
}

.status {
    background: rgba(181,255,53,.09);
    border: 1px solid rgba(181,255,53,.2);
    color: var(--green);
    padding: 7px 10px;
    border-radius: 20px;
    font-size: 10px;
    font-weight: 700;
}

.empty {
    text-align: center;
    padding: 45px 15px;
    color: var(--muted);
}

.empty .icon {
    font-size: 45px;
    margin-bottom: 18px;
}

.empty h3 {
    color: white;
    margin-bottom: 10px;
}

/* QUICK ACTIONS */

.quick-actions {
    display: grid;
    gap: 13px;
}

.action-card {
    display: flex;
    align-items: center;
    gap: 16px;
    background: #0a0e0a;
    border: 1px solid #293329;
    border-radius: 15px;
    padding: 18px;
    transition: .3s;
}

.action-card:hover {
    border-color: var(--green);
    transform: translateX(5px);
    background: #141b14;
}

.action-icon {
    width: 48px;
    height: 48px;
    flex-shrink: 0;
    display: grid;
    place-items: center;
    border-radius: 14px;
    background: rgba(181,255,53,.1);
    font-size: 22px;
}

.action-card h3 {
    font-size: 14px;
    margin-bottom: 6px;
}

.action-card p {
    color: var(--muted);
    font-size: 11px;
    line-height: 1.5;
}

.action-arrow {
    margin-left: auto;
    color: var(--green);
    font-size: 20px;
}

/* GREEN PROMO */

.green-banner {
    margin-top: 25px;
    background: linear-gradient(110deg, #b5ff35, #75d721);
    color: #10170a;
    padding: 30px;
    border-radius: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
    overflow: hidden;
    position: relative;
}

.green-banner h2 {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 25px;
}

.green-banner p {
    font-size: 12px;
    margin-top: 9px;
    opacity: .8;
}

.green-banner .btn {
    background: #10170a;
    color: var(--green);
    white-space: nowrap;
}

.footer {
    text-align: center;
    padding: 25px;
    border-top: 1px solid var(--border);
    font-size: 12px;
    color: #748172;
}

.footer strong {
    color: var(--green);
}

/* ANIMATION */

@keyframes fadeUp {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* RESPONSIVE */

@media(max-width: 1050px) {
    .stats-grid {
        grid-template-columns: repeat(2, 1fr);
    }

    .content-grid {
        grid-template-columns: 1fr;
    }
}

@media(max-width: 700px) {
    .navbar {
        padding: 0 20px;
    }

    .nav-links {
        gap: 12px;
    }

    .nav-links a {
        font-size: 11px;
    }

    .user-profile {
        display: none;
    }

    .container {
        padding: 30px 15px;
    }

    .welcome {
        flex-direction: column;
        align-items: flex-start;
    }

    .stats-grid {
        gap: 12px;
    }

    .stat-card {
        padding: 18px;
    }

    .stat-value {
        font-size: 25px;
    }

    .panel {
        padding: 18px;
    }

    .green-banner {
        flex-direction: column;
        align-items: flex-start;
    }
}

</style>
</head>

<body>

<nav class="navbar">

    <a href="index.jsp" class="logo">Volt<span>Go.</span></a>

    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="stations.jsp">Stations</a>
        <a href="booking.jsp">Booking</a>
        <a href="dashboard.jsp" class="active">Dashboard</a>
        <a href="my-bookings.jsp">History</a>
    </div>

 <div class="nav-user-actions">

    <div class="user-profile">
        <div class="avatar">
            <%= name.substring(0,1).toUpperCase() %>
        </div>
        <span><%= name %></span>
    </div>

    <a href="LogoutServlet" class="logout-btn">
        <span>↪</span> Logout
    </a>

</div>

</nav>

<div class="container">

    <!-- WELCOME -->

    <section class="welcome">

        <div>
            <div class="tag">VOLTGO DRIVER PORTAL</div>

            <h1>Welcome back, <span><%= name %>.</span></h1>

            <p>
                Your EV journey starts here. Track your charging activity
                and manage your reservations.
            </p>
        </div>

        <div class="welcome-actions">
            <a href="booking.jsp" class="btn btn-green">
                ⚡ Book Charging
            </a>

            <a href="stations.jsp" class="btn btn-dark">
                Explore Stations →
            </a>
        </div>

    </section>

    <!-- STATISTICS -->

    <section class="stats-grid">

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon">⚡</div>
            </div>

            <div class="stat-label">Total Bookings</div>

            <div class="stat-value counter" data-value="<%= bookingCount %>">
                0
            </div>

            <div class="stat-footer">Your charging reservations</div>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon">🔋</div>
            </div>

            <div class="stat-label">Energy Reserved</div>

            <div class="stat-value">
                <%= String.format("%.1f", totalEnergy) %>
            </div>

            <div class="stat-footer">Total booked energy in kWh</div>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon">₹</div>
            </div>

            <div class="stat-label">Total Booking Value</div>

            <div class="stat-value">
                ₹<%= String.format("%.0f", totalSpent) %>
            </div>

            <div class="stat-footer">Estimated booking amount</div>
        </div>

        <div class="stat-card">
            <div class="stat-top">
                <div class="stat-icon">✓</div>
            </div>

            <div class="stat-label">Confirmed Bookings</div>

            <div class="stat-value counter" data-value="<%= confirmedCount %>">
                0
            </div>

            <div class="stat-footer">Successfully reserved sessions</div>
        </div>

    </section>

    <!-- MAIN CONTENT -->

    <section class="content-grid">

        <!-- RECENT BOOKINGS -->

        <div class="panel">

            <div class="panel-heading">

                <div>
                    <h2>Recent Bookings</h2>
                    <p>Your latest EV charging reservations</p>
                </div>

                <a href="my-bookings.jsp" class="view-all">
                    View All →
                </a>

            </div>

            <div class="table-wrap">

                <table>

                    <thead>
                        <tr>
                            <th>Booking</th>
                            <th>Station</th>
                            <th>Date</th>
                            <th>Energy</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>

                    <tbody>

                    <%
                        boolean found = false;

                        try (Connection con = DBConnection.getConnection();
                             PreparedStatement ps = con.prepareStatement(recentSQL)) {

                            ps.setString(1, email);

                            try (ResultSet rs = ps.executeQuery()) {

                                while (rs.next()) {
                                    found = true;
                    %>

                        <tr>

                            <td>
                                #VG<%= rs.getInt("id") %>
                            </td>

                            <td>
                                <%= rs.getString("station") %>
                            </td>

                            <td>
                                <%= rs.getDate("booking_date") %>
                                <small><%= rs.getTime("booking_time") %></small>
                            </td>

                            <td>
                                <%= rs.getBigDecimal("units") %> kWh
                            </td>

                            <td>
                                ₹<%= rs.getBigDecimal("total_amount") %>
                            </td>

                            <td>
                                <span class="status">
                                    <%= rs.getString("status") %>
                                </span>
                            </td>

                        </tr>

                    <%
                                }
                            }

                        } catch (SQLException e) {
                            application.log("Recent bookings error", e);
                    %>

                        <tr>
                            <td colspan="6">
                                Unable to load booking history.
                            </td>
                        </tr>

                    <%
                        }

                        if (!found) {
                    %>

                        <tr>
                            <td colspan="6">

                                <div class="empty">

                                    <div class="icon">⚡</div>

                                    <h3>No bookings yet</h3>

                                    <p>
                                        Your charging reservations
                                        will appear here.
                                    </p>

                                    <br>

                                    <a href="booking.jsp" class="btn btn-green">
                                        Book Your First Session
                                    </a>

                                </div>

                            </td>
                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

        </div>

        <!-- QUICK ACTIONS -->

        <div class="panel">

            <div class="panel-heading">

                <div>
                    <h2>Quick Actions</h2>
                    <p>Manage your VoltGo account</p>
                </div>

            </div>

            <div class="quick-actions">

                <a href="booking.jsp" class="action-card">

                    <div class="action-icon">⚡</div>

                    <div>
                        <h3>Book a Charging Slot</h3>
                        <p>Reserve your next charging session</p>
                    </div>

                    <div class="action-arrow">›</div>

                </a>

                <a href="stations.jsp" class="action-card">

                    <div class="action-icon">📍</div>

                    <div>
                        <h3>Find Charging Stations</h3>
                        <p>Explore available charging locations</p>
                    </div>

                    <div class="action-arrow">›</div>

                </a>

                <a href="my-bookings.jsp" class="action-card">

                    <div class="action-icon">📋</div>

                    <div>
                        <h3>Booking History</h3>
                        <p>Review your previous reservations</p>
                    </div>

                    <div class="action-arrow">›</div>

                </a>

                <a href="LogoutServlet" class="action-card">

                    <div class="action-icon">🚪</div>

                    <div>
                        <h3>Logout</h3>
                        <p>Securely exit your account</p>
                    </div>

                    <div class="action-arrow">›</div>

                </a>

            </div>

        </div>

    </section>

    <!-- GREEN PROMO -->

    <section class="green-banner">

        <div>
            <h2>Drive electric. Live green. 🌱</h2>

            <p>
                Every electric journey is a step towards
                a cleaner and smarter future.
            </p>
        </div>

        <a href="booking.jsp" class="btn">
            Reserve Your Charger →
        </a>

    </section>

</div>

<footer class="footer">

    © 2026 <strong>VoltGo</strong> Smart EV Charging System.
    Powering a greener future.

</footer>

<script>

// Animated counters
document.querySelectorAll('.counter').forEach(counter => {

    const target = Number(counter.dataset.value) || 0;
    const duration = 1000;
    const start = performance.now();

    function animate(now) {

        const progress = Math.min((now - start) / duration, 1);
        const value = Math.floor(progress * target);

        counter.textContent = value;

        if (progress < 1) {
            requestAnimationFrame(animate);
        }
    }

    requestAnimationFrame(animate);

});

// Scroll reveal animation
const observer = new IntersectionObserver(entries => {

    entries.forEach(entry => {

        if (entry.isIntersecting) {
            entry.target.style.opacity = 1;
            entry.target.style.transform = 'translateY(0)';
        }

    });

}, { threshold: 0.1 });

document.querySelectorAll('.panel, .stat-card, .green-banner')
.forEach(element => observer.observe(element));

</script>

</body>
</html>
