<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (!Boolean.TRUE.equals(session.getAttribute("adminLoggedIn"))) {
        response.sendRedirect("admin-login.jsp");
        return;
    }

    List<Map<String, Object>> users =
        (List<Map<String, Object>>) request.getAttribute("users");

    int totalUsers = users == null ? 0 : users.size();
%>

<!DOCTYPE html>
<html>
<head>
    <title>VoltGo Admin Dashboard</title>

    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700&family=Poppins:wght@300;400;600&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #050805;
            color: white;
            font-family: 'Poppins', sans-serif;
        }

        header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 22px 7%;
            background: #101510;
            border-bottom: 1px solid #263326;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 26px;
            font-weight: 700;
        }

        .logo span {
            color: #b6ff00;
        }

        .logout {
            text-decoration: none;
            background: #b6ff00;
            color: #071000;
            padding: 10px 20px;
            border-radius: 8px;
            font-weight: 700;
        }

        .container {
            padding: 45px 7%;
        }

        h1 {
            color: #b6ff00;
            margin-bottom: 10px;
        }

        .subtitle {
            color: #999;
            margin-bottom: 30px;
        }

        .stat {
            background: #101510;
            border: 1px solid #283728;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
            width: 250px;
        }

        .stat h3 {
            color: #aaa;
            font-size: 14px;
        }

        .stat h2 {
            color: #b6ff00;
            font-size: 35px;
            margin-top: 10px;
        }

        .table-box {
            overflow-x: auto;
            background: #101510;
            border: 1px solid #283728;
            border-radius: 15px;
        }

        table {
            width: 100%;
            min-width: 700px;
            border-collapse: collapse;
        }

        th {
            background: #182218;
            color: #b6ff00;
            text-align: left;
        }

        th, td {
            padding: 17px;
            border-bottom: 1px solid #263326;
        }

        tr:hover {
            background: #182018;
        }

        td {
            color: #ddd;
        }

        .empty {
            padding: 30px;
            text-align: center;
            color: #aaa;
        }

        .refresh {
            display: inline-block;
            margin-bottom: 20px;
            color: #b6ff00;
            text-decoration: none;
        }

        footer {
            text-align: center;
            color: #666;
            padding: 30px;
        }
    </style>
</head>

<body>

<header>
    <div class="logo">VOLT<span>GO</span> ADMIN</div>

    <a href="LogoutServlet" class="logout">Logout</a>
</header>

<div class="container">

    <h1>Admin Dashboard</h1>

    <p class="subtitle">
        Manage and monitor users registered on VoltGo.
    </p>

    <div class="stat">
        <h3>Total Registered Users</h3>
        <h2><%= totalUsers %></h2>
    </div>

    <a href="AdminUsersServlet" class="refresh">↻ Refresh User List</a>

    <div class="table-box">

        <table>

            <tr>
                <th>ID</th>
                <th>Full Name</th>
                <th>Email Address</th>
                <th>Phone Number</th>
                <th>Registered On</th>
            </tr>

            <%
                if (users != null && !users.isEmpty()) {

                    SimpleDateFormat sdf =
                        new SimpleDateFormat("dd-MM-yyyy HH:mm");

                    for (Map<String, Object> user : users) {
            %>

            <tr>
                <td><%= user.get("id") %></td>
                <td><%= user.get("name") %></td>
                <td><%= user.get("email") %></td>
                <td><%= user.get("phone") %></td>

                <td>
                    <%
                        Object date = user.get("created_at");

                        if (date != null) {
                            out.print(sdf.format(date));
                        } else {
                            out.print("N/A");
                        }
                    %>
                </td>
            </tr>

            <%
                    }
                } else {
            %>

            <tr>
                <td colspan="5" class="empty">
                    No users registered yet.
                </td>
            </tr>

            <%
                }
            %>

        </table>

    </div>

</div>

<footer>
    VoltGo Smart EV Charging System | Admin Control Panel
</footer>

</body>
</html>