<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Account | VoltGo</title>

    <link rel="stylesheet" href="css/style.css">

    <link href="https://fonts.googleapis.com/css2?family=Orbitron:wght@400;500;600;700;800&family=Inter:wght@300;400;500;600;700&display=swap"
          rel="stylesheet">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --green: #b6ff00;
            --green2: #7dff65;
            --bg: #070a08;
            --card: rgba(17, 24, 19, 0.94);
            --text: #f3f8f1;
            --muted: #8c9a8d;
            --border: rgba(182,255,0,0.16);
        }

        body {
            min-height: 100vh;
            background: var(--bg);
            color: var(--text);
            font-family: 'Inter', sans-serif;
            overflow-x: hidden;
        }

        /* Animated background */

        .background {
            position: fixed;
            inset: 0;
            z-index: -1;
            overflow: hidden;
            background:
                radial-gradient(circle at 15% 20%, #183318 0%, transparent 35%),
                radial-gradient(circle at 85% 80%, #10251a 0%, transparent 35%),
                #070a08;
        }

        .orb {
            position: absolute;
            width: 350px;
            height: 350px;
            border-radius: 50%;
            background: rgba(182,255,0,0.06);
            filter: blur(80px);
            animation: float 10s ease-in-out infinite alternate;
        }

        .orb.one {
            top: 10%;
            left: -100px;
        }

        .orb.two {
            bottom: 0;
            right: -100px;
            animation-delay: 3s;
        }

        @keyframes float {
            from {
                transform: translateY(-30px);
            }
            to {
                transform: translateY(60px);
            }
        }

        /* Navbar */

        nav {
            width: 100%;
            padding: 24px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-family: 'Orbitron', sans-serif;
            font-size: 25px;
            font-weight: 800;
            color: white;
            text-decoration: none;
            letter-spacing: 1px;
        }

        .logo span {
            color: var(--green);
        }

        .nav-link {
            text-decoration: none;
            color: var(--muted);
            font-size: 14px;
            transition: 0.3s;
        }

        .nav-link:hover {
            color: var(--green);
        }

        /* Main layout */

        .main {
            min-height: calc(100vh - 85px);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 35px 20px 60px;
        }

        .container {
            width: 100%;
            max-width: 1050px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            border: 1px solid var(--border);
            border-radius: 24px;
            overflow: hidden;
            background: rgba(10, 15, 11, 0.75);
            box-shadow: 0 0 70px rgba(182,255,0,0.07);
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

        /* Left panel */

        .left {
            padding: 55px 45px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background:
                linear-gradient(145deg,
                rgba(182,255,0,0.08),
                rgba(5,10,7,0.5));
            border-right: 1px solid var(--border);
        }

        .badge {
            display: inline-block;
            width: fit-content;
            padding: 9px 15px;
            border-radius: 30px;
            border: 1px solid rgba(182,255,0,0.25);
            color: var(--green);
            background: rgba(182,255,0,0.05);
            font-size: 11px;
            letter-spacing: 2px;
            margin-bottom: 28px;
        }

        .left h1 {
            font-family: 'Orbitron', sans-serif;
            font-size: 39px;
            line-height: 1.3;
            margin-bottom: 20px;
        }

        .left h1 span {
            color: var(--green);
        }

        .left p {
            color: var(--muted);
            line-height: 1.8;
            font-size: 14px;
        }

        .features {
            margin-top: 35px;
            display: flex;
            flex-direction: column;
            gap: 18px;
        }

        .feature {
            display: flex;
            gap: 13px;
            align-items: center;
            font-size: 13px;
            color: #d6e2d4;
        }

        .feature-icon {
            width: 38px;
            height: 38px;
            border-radius: 12px;
            display: grid;
            place-items: center;
            color: var(--green);
            background: rgba(182,255,0,0.08);
            border: 1px solid var(--border);
            font-size: 18px;
        }

        .eco {
            margin-top: 45px;
            font-size: 11px;
            color: #6f806f;
            letter-spacing: 2px;
        }

        /* Right panel */

        .right {
            padding: 45px 42px;
        }

        .form-title {
            font-family: 'Orbitron', sans-serif;
            font-size: 25px;
            margin-bottom: 10px;
        }

        .subtitle {
            color: var(--muted);
            font-size: 13px;
            margin-bottom: 30px;
        }

        .alert {
            padding: 13px 15px;
            margin-bottom: 20px;
            border-radius: 10px;
            font-size: 12px;
            display: none;
        }

        .alert.error {
            display: block;
            color: #ff8c8c;
            background: rgba(255,40,40,0.08);
            border: 1px solid rgba(255,40,40,0.2);
        }

        .alert.success {
            display: block;
            color: var(--green);
            background: rgba(182,255,0,0.08);
            border: 1px solid var(--border);
        }

        .field {
            margin-bottom: 19px;
        }

        label {
            display: block;
            margin-bottom: 9px;
            color: #c6d0c5;
            font-size: 12px;
            font-weight: 600;
        }

        .input-wrap {
            position: relative;
        }

        input {
            width: 100%;
            padding: 15px 16px;
            background: #0b110d;
            color: white;
            border: 1px solid #263428;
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
            color: #526052;
        }

        .toggle {
            position: absolute;
            right: 14px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: var(--muted);
            font-size: 12px;
            user-select: none;
        }

        .toggle:hover {
            color: var(--green);
        }

        .strength {
            margin-top: 9px;
            height: 4px;
            background: #263428;
            border-radius: 10px;
            overflow: hidden;
        }

        .strength-bar {
            height: 100%;
            width: 0;
            background: #ff4b4b;
            transition: 0.3s;
        }

        .strength-text {
            margin-top: 6px;
            font-size: 10px;
            color: var(--muted);
        }

        .terms {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            font-size: 11px;
            color: var(--muted);
            line-height: 1.6;
            margin: 22px 0;
        }

        .terms input {
            width: 15px;
            height: 15px;
            margin-top: 2px;
            accent-color: var(--green);
        }

        .terms a {
            color: var(--green);
            text-decoration: none;
        }

        .submit-btn {
            width: 100%;
            padding: 16px;
            border: none;
            border-radius: 12px;
            background: var(--green);
            color: #071006;
            font-size: 13px;
            font-weight: 800;
            cursor: pointer;
            transition: 0.3s;
            letter-spacing: 1px;
        }

        .submit-btn:hover {
            background: #d0ff57;
            transform: translateY(-3px);
            box-shadow: 0 8px 30px rgba(182,255,0,0.2);
        }

        .submit-btn:active {
            transform: scale(0.98);
        }

        .bottom-text {
            margin-top: 25px;
            text-align: center;
            color: var(--muted);
            font-size: 12px;
        }

        .bottom-text a {
            color: var(--green);
            text-decoration: none;
            font-weight: 700;
        }

        .bottom-text a:hover {
            text-decoration: underline;
        }

        .footer {
            text-align: center;
            color: #566256;
            padding: 20px;
            font-size: 11px;
        }

        /* Responsive */

        @media(max-width: 850px) {
            .container {
                grid-template-columns: 1fr;
                max-width: 520px;
            }

            .left {
                padding: 35px;
                border-right: none;
                border-bottom: 1px solid var(--border);
            }

            .left h1 {
                font-size: 29px;
            }

            .features {
                display: grid;
                grid-template-columns: 1fr 1fr;
            }

            .eco {
                margin-top: 25px;
            }

            .right {
                padding: 35px;
            }
        }

        @media(max-width: 480px) {
            nav {
                padding: 20px;
            }

            .logo {
                font-size: 20px;
            }

            .left, .right {
                padding: 28px 22px;
            }

            .features {
                grid-template-columns: 1fr;
            }

            .left h1 {
                font-size: 27px;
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
    <a href="login.jsp" class="nav-link">Already have an account? Login →</a>
</nav>

<div class="main">

    <div class="container">

        <!-- LEFT BRAND PANEL -->

        <div class="left">

            <div class="badge">⚡ SMART EV MOBILITY</div>

            <h1>
                Power Your<br>
                Journey.<br>
                <span>Join VoltGo.</span>
            </h1>

            <p>
                Your next electric journey starts here.
                Discover charging stations, reserve your
                charging slot and drive into a greener future.
            </p>

            <div class="features">

                <div class="feature">
                    <div class="feature-icon">⚡</div>
                    <div>Fast & Smart Charging</div>
                </div>

                <div class="feature">
                    <div class="feature-icon">📍</div>
                    <div>Find Nearby Stations</div>
                </div>

                <div class="feature">
                    <div class="feature-icon">🗓</div>
                    <div>Easy Slot Booking</div>
                </div>

                <div class="feature">
                    <div class="feature-icon">🌱</div>
                    <div>Eco-Friendly Mobility</div>
                </div>

            </div>

            <div class="eco">
                DRIVE ELECTRIC. LIVE GREEN.
            </div>

        </div>

        <!-- REGISTRATION FORM -->

        <div class="right">

            <h2 class="form-title">Create Account</h2>

            <p class="subtitle">
                Get started with your VoltGo experience.
            </p>

            <%
                String error = request.getParameter("error");
                String message = "";

                if ("exists".equals(error)) {
                    message = "This email is already registered. Please login.";
                } else if ("email".equals(error)) {
                    message = "Please enter a valid email address.";
                } else if ("phone".equals(error)) {
                    message = "Enter a valid 10-digit mobile number.";
                } else if ("password".equals(error)) {
                    message = "Password must contain at least 8 characters.";
                } else if ("mismatch".equals(error)) {
                    message = "Passwords do not match.";
                } else if ("empty".equals(error) || "missing".equals(error)) {
                    message = "Please fill in all required fields.";
                } else if ("failed".equals(error)) {
                    message = "Registration failed. Please try again.";
                }
            %>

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

            <form action="RegisterServlet" method="post" id="registerForm">

                <div class="field">
                    <label for="name">FULL NAME</label>
                    <input type="text"
                           id="name"
                           name="name"
                           placeholder="Enter your full name"
                           maxlength="100"
                           required>
                </div>

                <div class="field">
                    <label for="email">EMAIL ADDRESS</label>
                    <input type="email"
                           id="email"
                           name="email"
                           placeholder="you@example.com"
                           maxlength="120"
                           required>
                </div>

                <div class="field">
                    <label for="phone">MOBILE NUMBER</label>
                    <input type="tel"
                           id="phone"
                           name="phone"
                           placeholder="10-digit mobile number"
                           maxlength="10"
                           pattern="[0-9]{10}"
                           inputmode="numeric"
                           required>
                </div>

                <div class="field">
                    <label for="password">PASSWORD</label>

                    <div class="input-wrap">
                        <input type="password"
                               id="password"
                               name="password"
                               placeholder="Create a strong password"
                               minlength="8"
                               required>

                        <span class="toggle"
                              onclick="togglePassword('password', this)">
                            SHOW
                        </span>
                    </div>

                    <div class="strength">
                        <div class="strength-bar" id="strengthBar"></div>
                    </div>

                    <div class="strength-text" id="strengthText">
                        Password strength: Not entered
                    </div>
                </div>

                <div class="field">
                    <label for="confirmPassword">CONFIRM PASSWORD</label>

                    <div class="input-wrap">
                        <input type="password"
                               id="confirmPassword"
                               name="confirmPassword"
                               placeholder="Re-enter your password"
                               minlength="8"
                               required>

                        <span class="toggle"
                              onclick="togglePassword('confirmPassword', this)">
                            SHOW
                        </span>
                    </div>
                </div>

                <label class="terms">
                    <input type="checkbox" id="terms" required>
                    <span>
                        I agree to the VoltGo terms and conditions
                        and understand the privacy policy.
                    </span>
                </label>

                <button type="submit" class="submit-btn" id="submitBtn">
                    CREATE MY ACCOUNT →
                </button>

            </form>

            <div class="bottom-text">
                Already registered?
                <a href="login.jsp">Sign in here</a>
            </div>

        </div>

    </div>

</div>

<div class="footer">
    © 2026 VoltGo Smart EV Charging System | Powering a Greener Tomorrow
</div>

<script>

    // Password visibility toggle

    function togglePassword(id, element) {
        const input = document.getElementById(id);

        if (input.type === "password") {
            input.type = "text";
            element.innerText = "HIDE";
        } else {
            input.type = "password";
            element.innerText = "SHOW";
        }
    }

    // Password strength checker

    const password = document.getElementById("password");
    const strengthBar = document.getElementById("strengthBar");
    const strengthText = document.getElementById("strengthText");

    password.addEventListener("input", function () {

        let score = 0;
        const value = password.value;

        if (value.length >= 8) score++;
        if (/[A-Z]/.test(value)) score++;
        if (/[a-z]/.test(value)) score++;
        if (/[0-9]/.test(value)) score++;
        if (/[^A-Za-z0-9]/.test(value)) score++;

        const levels = [
            { width: "0%", color: "#ff4b4b", text: "Not entered" },
            { width: "20%", color: "#ff4b4b", text: "Very Weak" },
            { width: "40%", color: "#ff9f43", text: "Weak" },
            { width: "60%", color: "#ffd43b", text: "Medium" },
            { width: "80%", color: "#7dff65", text: "Strong" },
            { width: "100%", color: "#b6ff00", text: "Very Strong" }
        ];

        strengthBar.style.width = levels[score].width;
        strengthBar.style.background = levels[score].color;

        strengthText.innerText =
                "Password strength: " + levels[score].text;
    });

    // Confirm password validation

    document.getElementById("registerForm")
        .addEventListener("submit", function (event) {

            const pass = document.getElementById("password").value;
            const confirm = document.getElementById("confirmPassword").value;

            if (pass !== confirm) {
                event.preventDefault();
                alert("Passwords do not match!");
                return;
            }

            if (!document.getElementById("terms").checked) {
                event.preventDefault();
                alert("Please accept the terms and conditions.");
                return;
            }

            document.getElementById("submitBtn").innerText =
                    "CREATING ACCOUNT...";
        });

</script>

</body>
</html>
