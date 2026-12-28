<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <title>VoltGo Admin Login</title>

    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700&family=Poppins:wght@300;400;600&display=swap"
          rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            background: #050805;
            color: white;
            font-family: 'Poppins', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-box {
            width: 100%;
            max-width: 430px;
            padding: 40px;
            background: #101510;
            border: 1px solid #253525;
            border-radius: 20px;
            box-shadow: 0 0 35px rgba(182,255,0,0.08);
        }

        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 27px;
            font-weight: 700;
            color: white;
            text-align: center;
        }

        .logo span {
            color: #b6ff00;
        }

        h2 {
            margin-top: 30px;
            text-align: center;
            color: #b6ff00;
        }

        p {
            text-align: center;
            color: #aaa;
            margin: 10px 0 25px;
        }

        input {
            width: 100%;
            padding: 14px;
            margin: 10px 0;
            background: #080c08;
            border: 1px solid #344334;
            border-radius: 9px;
            color: white;
            outline: none;
        }

        input:focus {
            border-color: #b6ff00;
            box-shadow: 0 0 10px rgba(182,255,0,0.15);
        }

        button {
            width: 100%;
            padding: 14px;
            margin-top: 20px;
            border: none;
            border-radius: 9px;
            background: #b6ff00;
            color: #071000;
            font-weight: 700;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: white;
            transform: translateY(-2px);
        }

        .error {
            color: #ff6464;
            text-align: center;
            margin-top: 15px;
        }

        .back {
            display: block;
            text-align: center;
            color: #b6ff00;
            margin-top: 25px;
            text-decoration: none;
        }
    </style>
</head>

<body>

<div class="login-box">

    <div class="logo">VOLT<span>GO</span></div>

    <h2>Admin Portal</h2>
    <p>Manage VoltGo registered users</p>

    <form action="AdminLoginServlet" method="post">

        <input type="text"
               name="username"
               placeholder="Admin Username"
               required>

        <input type="password"
               name="password"
               placeholder="Admin Password"
               required>

        <button type="submit">ACCESS ADMIN DASHBOARD</button>

    </form>

    <%
        String error = request.getParameter("error");

        if ("invalid".equals(error)) {
    %>
        <div class="error">Invalid admin username or password.</div>
    <%
        } else if ("empty".equals(error)) {
    %>
        <div class="error">Please enter all login details.</div>
    <%
        }
    %>

    <a href="index.jsp" class="back">← Back to VoltGo Home</a>

</div>

</body>
</html>