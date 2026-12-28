
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("name");
    boolean loggedIn = username != null;
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>VoltGo | Smart EV Charging Network</title>

    <meta name="description"
          content="Discover EV charging stations, book charging slots and power your electric journey with VoltGo.">

    <link rel="stylesheet" href="css/app.css">
    <link rel="stylesheet" href="css/landing.css">

    <script src="js/landing.js" defer></script>
</head>

<body class="landing-page">

<!-- ANIMATED BACKGROUND -->

<div class="landing-glow glow-left"></div>
<div class="landing-glow glow-right"></div>

<div class="landing-particles" id="landingParticles"></div>

<!-- NAVBAR -->

<nav class="landing-navbar">

    <a href="index.jsp" class="brand">
        <span class="brand-symbol">ϟ</span>
        VOLT<span>GO</span>
    </a>

    <div class="landing-links">
        <a href="#home" class="active">Home</a>
        <a href="#features">Features</a>
        <a href="#how-it-works">How It Works</a>
        <a href="stations.jsp">Stations</a>
        <a href="admin-login.jsp" class="admin-link">Admin Portal</a>
        <a href="nearby-stations.jsp">Nearby Map</a>
    </div>

    <div class="landing-actions">

        <% if(loggedIn) { %>

            <a href="dashboard.jsp" class="nav-login">
                Dashboard
            </a>

            <a href="LogoutServlet" class="nav-cta">
                Logout ↗
            </a>

        <% } else { %>

            <a href="login.jsp" class="nav-login">
                Login
            </a>

            <a href="register.jsp" class="nav-cta">
                Get Started ↗
            </a>

        <% } %>

    </div>

    <button class="mobile-menu" id="mobileMenu"
            aria-label="Toggle navigation">
        <span></span>
        <span></span>
        <span></span>
    </button>

</nav>

<!-- HERO SECTION -->

<section class="landing-hero" id="home">

    <div class="hero-content">

        <div class="hero-badge">
            <span class="hero-pulse"></span>
            THE FUTURE OF EV CHARGING IS HERE
        </div>

        <h1>
            Charge smarter.<br>
            Drive <span>greener.</span><br>
            Go <span class="hero-outline">VoltGo.</span>
        </h1>

        <p class="hero-description">
            Discover charging stations, reserve your perfect slot,
            and power your electric journey with a smarter
            and cleaner charging experience.
        </p>

        <div class="hero-buttons">

            <a href="stations.jsp" class="hero-primary-btn">
                Find Charging Stations
                <span>↗</span>
            </a>

            <a href="register.jsp" class="hero-secondary-btn">
                Join VoltGo <span>ϟ</span>
            </a>

        </div>

        <div class="hero-trust">

            <div class="trust-item">
                <span class="trust-icon">⚡</span>
                <span>Smart Charging</span>
            </div>

            <div class="trust-item">
                <span class="trust-icon">◉</span>
                <span>Easy Booking</span>
            </div>

            <div class="trust-item">
                <span class="trust-icon">♻</span>
                <span>Green Mobility</span>
            </div>

        </div>

    </div>

    <!-- EV VISUAL -->

    <div class="hero-visual">

        <div class="visual-grid"></div>

        <div class="orbit orbit-outer"></div>
        <div class="orbit orbit-middle"></div>
        <div class="orbit orbit-inner"></div>

        <div class="electric-core">
            <div class="core-light"></div>
            <span>ϟ</span>
        </div>

        <div class="hero-car">
            <svg viewBox="0 0 650 300"
                 xmlns="http://www.w3.org/2000/svg">

                <defs>
                    <linearGradient id="carBody" x1="0" y1="0" x2="1" y2="1">
                        <stop offset="0%" stop-color="#eaffd1"/>
                        <stop offset="45%" stop-color="#b5ff35"/>
                        <stop offset="100%" stop-color="#5c9e12"/>
                    </linearGradient>

                    <linearGradient id="windowGlow" x1="0" y1="0" x2="1" y2="1">
                        <stop offset="0%" stop-color="#18251a"/>
                        <stop offset="100%" stop-color="#526c50"/>
                    </linearGradient>
                </defs>

                <!-- CAR SHADOW -->

                <ellipse cx="325" cy="245" rx="255" ry="32"
                         fill="#b5ff35" opacity=".12"/>

                <!-- CAR BODY -->

                <path d="M75 192
                         L105 158
                         Q125 145 175 138
                         L245 65
                         Q270 40 320 40
                         L405 40
                         Q440 45 475 90
                         L530 145
                         Q575 158 590 185
                         L595 220
                         Q590 235 570 238
                         L85 238
                         Q60 230 65 210 Z"
                      fill="url(#carBody)"
                      stroke="#caff70"
                      stroke-width="4"/>

                <!-- WINDOWS -->

                <path d="M190 133
                         L255 67
                         Q280 52 315 52
                         L350 52
                         L350 133 Z"
                      fill="url(#windowGlow)"
                      stroke="#d8ff9c"
                      stroke-width="3"/>

                <path d="M365 52
                         L400 52
                         Q430 60 455 95
                         L490 133
                         L365 133 Z"
                      fill="url(#windowGlow)"
                      stroke="#d8ff9c"
                      stroke-width="3"/>

                <!-- FRONT LIGHT -->

                <path d="M520 165 L565 177 L570 195 L515 190 Z"
                      fill="#f3ffdc"/>

                <!-- REAR LIGHT -->

                <path d="M85 180 L125 168 L130 190 L85 202 Z"
                      fill="#ff6464"/>

                <!-- DOOR DETAILS -->

                <path d="M350 138 L350 220"
                      stroke="#609e20"
                      stroke-width="4"/>

                <path d="M400 155 L435 155"
                      stroke="#477a17"
                      stroke-width="5"
                      stroke-linecap="round"/>

                <!-- WHEELS -->

                <circle cx="180" cy="230" r="54" fill="#101410"/>
                <circle cx="180" cy="230" r="35" fill="#3a4438"/>
                <circle cx="180" cy="230" r="22" fill="#b5ff35"/>
                <circle cx="180" cy="230" r="10" fill="#101410"/>

                <circle cx="485" cy="230" r="54" fill="#101410"/>
                <circle cx="485" cy="230" r="35" fill="#3a4438"/>
                <circle cx="485" cy="230" r="22" fill="#b5ff35"/>
                <circle cx="485" cy="230" r="10" fill="#101410"/>

            </svg>
        </div>

        <!-- FLOATING CHARGING CARD -->

        <div class="floating-charge-card">

            <div class="charge-card-icon">ϟ</div>

            <div>
                <span class="charge-card-label">ELECTRIC ENERGY</span>
                <h3>Smart Charging</h3>
                <p><span class="online-dot"></span> Ready for your journey</p>
            </div>

        </div>

        <!-- FLOATING ECO CARD -->

        <div class="floating-eco-card">
            <span class="eco-icon">♻</span>
            <div>
                <h3>Drive Green</h3>
                <p>Charge into the future</p>
            </div>
        </div>

        <div class="visual-caption">
            <span>VOLTGO ELECTRIC NETWORK</span>
            <span>01 / 03</span>
        </div>

    </div>

</section>

<!-- NETWORK STATS -->

<section class="network-stats reveal">

    <div class="network-stat">
        <span class="stat-icon">ϟ</span>
        <div>
            <h2 class="counter" data-target="24">0</h2>
            <p>Smart Charging Access</p>
        </div>
    </div>

    <div class="network-stat">
        <span class="stat-icon">◉</span>
        <div>
            <h2 class="counter" data-target="100">0</h2>
            <p>Electric Mobility</p>
        </div>
    </div>

    <div class="network-stat">
        <span class="stat-icon">▦</span>
        <div>
            <h2>Easy</h2>
            <p>Online Reservations</p>
        </div>
    </div>

    <div class="network-stat">
        <span class="stat-icon">♻</span>
        <div>
            <h2>Green</h2>
            <p>Cleaner Transportation</p>
        </div>
    </div>

</section>

<!-- FEATURES -->

<section class="features-section reveal" id="features">

    <div class="section-intro">

        <div class="section-badge">WHY VOLTGO?</div>

        <h2>
            Everything you need.<br>
            <span>One electric platform.</span>
        </h2>

        <p>
            Your complete EV charging companion.
            Find stations, book slots, and manage your
            charging journey with ease.
        </p>

    </div>

    <div class="feature-grid">

        <div class="feature-card">

            <div class="feature-number">01</div>

            <div class="feature-icon">
                <svg viewBox="0 0 24 24" fill="none">
                    <circle cx="10" cy="10" r="7"
                            stroke="currentColor" stroke-width="2"/>
                    <path d="M15 15L21 21"
                          stroke="currentColor" stroke-width="2"/>
                    <path d="M10 6V14M6 10H14"
                          stroke="currentColor" stroke-width="1.5"/>
                </svg>
            </div>

            <h3>Find Stations</h3>

            <p>
                Discover EV charging stations by location
                and find the right charging point for your journey.
            </p>

            <a href="stations.jsp">Explore Stations ↗</a>

        </div>

        <div class="feature-card featured-card">

            <div class="feature-number">02</div>

            <div class="feature-icon">
                <svg viewBox="0 0 24 24" fill="none">
                    <rect x="3" y="4" width="18" height="17"
                          rx="3" stroke="currentColor" stroke-width="2"/>
                    <path d="M8 2V7M16 2V7M3 10H21"
                          stroke="currentColor" stroke-width="2"/>
                    <path d="M8 14H11V17H8Z"
                          fill="currentColor"/>
                </svg>
            </div>

            <h3>Book Your Slot</h3>

            <p>
                Reserve your preferred charging station
                and time slot before you arrive.
            </p>

            <a href="booking.jsp">Book Charging ↗</a>

        </div>

        <div class="feature-card">

            <div class="feature-number">03</div>

            <div class="feature-icon">
                <svg viewBox="0 0 24 24" fill="none">
                    <circle cx="12" cy="8" r="4"
                            stroke="currentColor" stroke-width="2"/>
                    <path d="M4 21C4 16 7 14 12 14C17 14 20 16 20 21"
                          stroke="currentColor" stroke-width="2"/>
                </svg>
            </div>

            <h3>Manage Your Journey</h3>

            <p>
                Track bookings, view charging history,
                and manage your account from one dashboard.
            </p>

            <a href="dashboard.jsp">My Dashboard ↗</a>

        </div>

    </div>

</section>

<!-- HOW IT WORKS -->

<section class="how-section reveal" id="how-it-works">

    <div class="section-intro">

        <div class="section-badge">SIMPLE. SMART. ELECTRIC.</div>

        <h2>
            Three steps.<br>
            <span>One smarter journey.</span>
        </h2>

    </div>

    <div class="steps-grid">

        <div class="step-card">

            <div class="step-circle">01</div>

            <div class="step-icon">⌕</div>

            <h3>Discover</h3>

            <p>
                Search for charging stations
                and explore available locations.
            </p>

        </div>

        <div class="step-connector">━━━━ ϟ ━━━━</div>

        <div class="step-card">

            <div class="step-circle">02</div>

            <div class="step-icon">▦</div>

            <h3>Reserve</h3>

            <p>
                Select your station and preferred
                charging time to make a booking.
            </p>

        </div>

        <div class="step-connector">━━━━ ϟ ━━━━</div>

        <div class="step-card">

            <div class="step-circle">03</div>

            <div class="step-icon">⚡</div>

            <h3>Charge & Go</h3>

            <p>
                Arrive at your station,
                charge your EV, and continue your journey.
            </p>

        </div>

    </div>

</section>

<!-- CTA -->

<section class="landing-cta reveal">

    <div class="cta-glow"></div>

    <div class="cta-content">

        <div class="section-badge">YOUR ELECTRIC FUTURE STARTS HERE</div>

        <h2>
            Ready to power<br>
            <span>your next journey?</span>
        </h2>

        <p>
            Join VoltGo and experience a smarter way
            to find and reserve EV charging stations.
        </p>

        <div class="hero-buttons">

            <a href="stations.jsp" class="hero-primary-btn">
                Explore Stations ↗
            </a>

            <a href="register.jsp" class="hero-secondary-btn">
                Create Account
            </a>

        </div>

    </div>

    <div class="cta-symbol">ϟ</div>

</section>

<!-- FOOTER -->

<footer class="landing-footer">

    <div class="footer-top">

        <div class="footer-brand">

            <a href="index.jsp" class="brand">
                ϟ VOLT<span>GO</span>
            </a>

            <p>
                Powering a cleaner future through
                smarter electric vehicle charging.
            </p>

        </div>

        <div class="footer-links">

            <div>
                <h4>Explore</h4>
                <a href="stations.jsp">Stations</a>
                <a href="booking.jsp">Bookings</a>
                <a href="dashboard.jsp">Dashboard</a>
            </div>

            <div>
                <h4>Account</h4>
                <a href="login.jsp">Login</a>
                <a href="register.jsp">Register</a>
            </div>

            <div>
                <h4>VoltGo</h4>
                <a href="about.jsp">About Us</a>
                <a href="contact.jsp">Contact</a>
            </div>

        </div>

    </div>

    <div class="footer-bottom">
        <span>© 2026 VoltGo Technologies</span>
        <span>Drive Electric. Live Smarter. <b>ϟ</b></span>
    </div>

</footer>

</body>
</html>
