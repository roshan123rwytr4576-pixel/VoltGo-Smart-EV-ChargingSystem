<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    if (session.getAttribute("email") != null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String error = request.getParameter("error");
    String message = "";

    if ("invalid".equals(error)) {
        message = "Invalid email or password. Please try again.";
    } else if ("empty".equals(error)) {
        message = "Please enter your email and password.";
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Login | VoltGo</title>

    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@500;700;800&family=Inter:wght@400;500;600;700&display=swap"
          rel="stylesheet">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --green: #b6ff00;
            --bg: #070a08;
            --card: #101711;
            --text: #f4fff1;
            --muted: #849184;
        }

        body {
            min-height: 100vh;
            background: var(--bg);
            color: var(--text);
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
        }

        .background {
            position: fixed;
            inset: 0;
            z-index: -1;
            background:
                radial-gradient(circle at 20% 20%, #17351a, transparent 40%),
                radial-gradient(circle at 80% 80%, #15301c, transparent 40%),
                #070a08;
        }

        .orb {
            position: absolute;
            width: 350px;
            height: 350px;
            background: rgba(182,255,0,0.08);
            border-radius: 50%;
            filter: blur(90px);
            animation: float 8s infinite alternate ease-in-out;
        }

        .orb.one {
            top: 10%;
            left: -100px;
        }

        .orb.two {
            right: -100px;
            bottom: 0;
            animation-delay: 3s;
        }

        @keyframes float {
            from {
                transform: translateY(-30px);
            }
            to {
                transform: translateY(50px);
            }
        }

        nav {
            padding: 25px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 26px;
            font-weight: 800;
            color: white;
            text-decoration: none;
        }

        .logo span {
            color: var(--green);
        }

        nav a:last-child {
            color: var(--muted);
            text-decoration: none;
            font-size: 13px;
        }

        nav a:last-child:hover {
            color: var(--green);
        }

        .main {
            min-height: calc(100vh - 90px);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 20px 60px;
        }

        .login-box {
            width: 100%;
            max-width: 450px;
            padding: 45px;
            background: rgba(16,23,17,0.94);
            border: 1px solid rgba(182,255,0,0.2);
            border-radius: 25px;
            box-shadow: 0 0 60px rgba(182,255,0,0.07);
            animation: appear 0.8s ease;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .badge {
            display: inline-block;
            padding: 9px 15px;
            border-radius: 30px;
            border: 1px solid rgba(182,255,0,0.25);
            color: var(--green);
            background: rgba(182,255,0,0.05);
            font-size: 11px;
            letter-spacing: 2px;
            margin-bottom: 25px;
        }

        h1 {
            font-family: 'Orbitron', sans-serif;
            font-size: 30px;
            margin-bottom: 12px;
        }

        h1 span {
            color: var(--green);
        }

        .subtitle {
            color: var(--muted);
            font-size: 13px;
            line-height: 1.7;
            margin-bottom: 30px;
        }

        .alert {
            padding: 14px;
            border-radius: 10px;
            font-size: 12px;
            margin-bottom: 20px;
        }

        .error {
            background: rgba(255,50,50,0.08);
            border: 1px solid rgba(255,50,50,0.2);
            color: #ff9292;
        }

        .success {
            background: rgba(182,255,0,0.08);
            border: 1px solid rgba(182,255,0,0.2);
            color: var(--green);
        }

        .field {
            margin-bottom: 22px;
        }

        label {
            display: block;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 10px;
            color: #c7d4c6;
        }

        .input-wrap {
            position: relative;
        }

        input[type="email"],
        input[type="password"],
        input[type="text"] {
            width: 100%;
            padding: 16px;
            background: #090e0a;
            color: white;
            border: 1px solid #29372a;
            border-radius: 12px;
            outline: none;
            font-size: 13px;
            transition: 0.3s;
        }

        input:focus {
            border-color: var(--green);
            box-shadow: 0 0 0 3px rgba(182,255,0,0.06);
        }

        input::placeholder {
            color: #566456;
        }

        .toggle {
            position: absolute;
            right: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--muted);
            cursor: pointer;
            font-size: 11px;
        }

        .toggle:hover {
            color: var(--green);
        }

        .options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 10px 0 25px;
            font-size: 12px;
            color: var(--muted);
        }

        .remember {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .remember input {
            accent-color: var(--green);
        }

        .submit-btn {
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 12px;
            background: var(--green);
            color: #071006;
            font-weight: 800;
            font-size: 13px;
            letter-spacing: 1px;
            cursor: pointer;
            transition: 0.3s;
        }

        .submit-btn:hover {
            background: #d0ff55;
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(182,255,0,0.2);
        }

        .register {
            text-align: center;
            margin-top: 25px;
            font-size: 12px;
            color: var(--muted);
        }

        .register a {
            color: var(--green);
            text-decoration: none;
            font-weight: 700;
        }

        .register a:hover {
            text-decoration: underline;
        }

        .footer {
            text-align: center;
            padding: 20px;
            font-size: 11px;
            color: #586558;
        }

        @media(max-width: 480px) {
            .login-box {
                padding: 30px 22px;
            }

            h1 {
                font-size: 25px;
            }

            nav {
                padding: 20px;
            }
        }

    </style>
</head>

<body>

<div class="background">
    <div class="orb one"></div>
    <div class="orb two"></div>
</div>

<nav>
    <a href="index.jsp" class="logo">VOLT<span>GO</span></a>
    <a href="index.jsp">← Back to Home</a>
</nav>

<div class="main">

    <div class="login-box">

        <div class="badge">⚡ VOLTGO SMART MOBILITY</div>

        <h1>Welcome <span>Back.</span></h1>

        <p class="subtitle">
            Login to your VoltGo account and continue
            your journey towards smarter electric mobility.
        </p>

        <% if (!message.isEmpty()) { %>
            <div class="alert error">
                ⚠ <%= message %>
            </div>
        <% } %>

        <% if ("registered".equals(request.getParameter("success"))) { %>
            <div class="alert success">
                ✓ Registration successful! Please login.
            </div>
        <% } %>

        <form action="LoginServlet" method="post" id="loginForm">

            <div class="field">
                <label for="email">EMAIL ADDRESS</label>

                <input type="email"
                       id="email"
                       name="email"
                       placeholder="you@example.com"
                       maxlength="120"
                       autocomplete="username"
                       required>
            </div>

            <div class="field">
                <label for="password">PASSWORD</label>

                <div class="input-wrap">
                    <input type="password"
                           id="password"
                           name="password"
                           placeholder="Enter your password"
                           autocomplete="current-password"
                           required>

                    <span class="toggle"
                          onclick="togglePassword()"
                          id="toggleText">SHOW</span>
                </div>
            </div>

            <div class="options">
                <label class="remember">
                    <input type="checkbox" name="remember">
                    Remember me
                </label>

                <span>Secure Login 🔒</span>
            </div>

            <button type="submit" class="submit-btn" id="loginBtn">
                LOGIN TO VOLTGO →
            </button>

        </form>

        <div class="register">
            Don't have an account?
            <a href="register.jsp">Create Account</a>
        </div>

    </div>

</div>

<div class="footer">
    © 2026 VoltGo Smart EV Charging System | Drive Electric. Live Green.
</div>

<script>

    function togglePassword() {

        const password = document.getElementById("password");
        const toggle = document.getElementById("toggleText");

        if (password.type === "password") {
            password.type = "text";
            toggle.innerText = "HIDE";
        } else {
            password.type = "password";
            toggle.innerText = "SHOW";
        }
    }

    document.getElementById("loginForm")
        .addEventListener("submit", function () {

            document.getElementById("loginBtn").innerText =
                    "AUTHENTICATING...";
        });

</script>

</body>
</html>