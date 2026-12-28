
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String userName = (String) session.getAttribute("name");
    if (userName == null) {
        userName = "EV Driver";
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VoltGo | Smart Charging Booking</title>

<style>
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&family=Space+Grotesk:wght@500;600;700&display=swap');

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
        radial-gradient(circle at 15% 10%, rgba(181,255,53,.08), transparent 30%),
        radial-gradient(circle at 90% 80%, rgba(125,229,34,.05), transparent 30%);
}

a {
    text-decoration: none;
    color: inherit;
}

.navbar {
    height: 80px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    padding: 0 7%;
    border-bottom: 1px solid #202720;
    background: rgba(8,11,8,.92);
    position: sticky;
    top: 0;
    z-index: 100;
    backdrop-filter: blur(15px);
}

.logo {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 26px;
    font-weight: 700;
    color: var(--green);
    letter-spacing: -1px;
}

.logo span {
    color: white;
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 30px;
}

.nav-links a {
    font-size: 14px;
    color: #a9b5a5;
    transition: .3s;
}

.nav-links a:hover {
    color: var(--green);
}

.profile {
    background: #182018;
    border: 1px solid #354235;
    padding: 10px 17px;
    border-radius: 30px;
    font-size: 13px;
    color: var(--green);
}

.container {
    max-width: 1250px;
    margin: auto;
    padding: 55px 25px 80px;
}

.page-heading {
    margin-bottom: 40px;
    animation: fadeUp .7s ease;
}

.tag {
    color: var(--green);
    font-size: 12px;
    font-weight: 700;
    letter-spacing: 3px;
    text-transform: uppercase;
    margin-bottom: 17px;
}

.page-heading h1 {
    font-family: 'Space Grotesk', sans-serif;
    font-size: clamp(35px, 5vw, 57px);
    letter-spacing: -2px;
    line-height: 1.1;
}

.page-heading h1 span {
    color: var(--green);
}

.page-heading p {
    color: var(--muted);
    margin-top: 16px;
    line-height: 1.8;
    max-width: 600px;
    font-size: 15px;
}

.booking-layout {
    display: grid;
    grid-template-columns: 1.65fr 1fr;
    gap: 25px;
    align-items: start;
}

.booking-card, .summary-card {
    background: linear-gradient(145deg, #121812, #0d110d);
    border: 1px solid var(--border);
    border-radius: 22px;
    padding: 30px;
    animation: fadeUp .8s ease;
}

.card-heading {
    display: flex;
    align-items: center;
    gap: 14px;
    margin-bottom: 30px;
}

.heading-icon {
    width: 48px;
    height: 48px;
    background: rgba(181,255,53,.1);
    border: 1px solid rgba(181,255,53,.25);
    border-radius: 14px;
    display: grid;
    place-items: center;
    color: var(--green);
    font-size: 23px;
}

.card-heading h2 {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 22px;
}

.card-heading p {
    font-size: 12px;
    color: var(--muted);
    margin-top: 5px;
}

.form-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 22px;
}

.field {
    display: flex;
    flex-direction: column;
    gap: 10px;
}

.full {
    grid-column: 1 / -1;
}

label {
    font-size: 13px;
    font-weight: 600;
    color: #c9d4c5;
}

input, select {
    width: 100%;
    background: #080c08;
    border: 1px solid #303b30;
    color: white;
    border-radius: 12px;
    padding: 15px;
    font-size: 14px;
    outline: none;
    transition: .25s;
    font-family: 'Inter', sans-serif;
}

input:focus, select:focus {
    border-color: var(--green);
    box-shadow: 0 0 0 3px rgba(181,255,53,.08);
}

select option {
    background: #101510;
}

.station-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 12px;
}

.station-option {
    border: 1px solid #303b30;
    background: #090d09;
    border-radius: 14px;
    padding: 17px;
    cursor: pointer;
    transition: .25s;
    position: relative;
}

.station-option:hover {
    border-color: #789b52;
    transform: translateY(-3px);
}

.station-option.selected {
    border-color: var(--green);
    background: rgba(181,255,53,.07);
    box-shadow: inset 0 0 0 1px rgba(181,255,53,.15);
}

.station-option input {
    display: none;
}

.station-name {
    font-size: 14px;
    font-weight: 700;
    margin-bottom: 8px;
}

.station-location {
    font-size: 12px;
    color: var(--muted);
    line-height: 1.6;
}

.station-meta {
    display: flex;
    justify-content: space-between;
    margin-top: 15px;
    font-size: 12px;
}

.station-meta strong {
    color: var(--green);
}

.station-meta span {
    color: #94a28f;
}

.connector-options {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 10px;
}

.connector {
    border: 1px solid #303b30;
    background: #090d09;
    border-radius: 12px;
    padding: 15px 8px;
    text-align: center;
    cursor: pointer;
    transition: .25s;
    font-size: 13px;
}

.connector:hover {
    border-color: #789b52;
}

.connector.active {
    border-color: var(--green);
    color: var(--green);
    background: rgba(181,255,53,.07);
}

.connector input {
    display: none;
}

.connector strong {
    display: block;
    font-size: 19px;
    margin-bottom: 7px;
}

.submit-btn {
    width: 100%;
    margin-top: 28px;
    padding: 17px;
    background: var(--green);
    color: #10170a;
    border: none;
    border-radius: 13px;
    font-size: 15px;
    font-weight: 800;
    cursor: pointer;
    transition: .3s;
    box-shadow: 0 8px 25px rgba(181,255,53,.1);
}

.submit-btn:hover {
    background: #c9ff67;
    transform: translateY(-3px);
    box-shadow: 0 12px 30px rgba(181,255,53,.2);
}

.summary-card {
    position: sticky;
    top: 105px;
}

.summary-title {
    font-family: 'Space Grotesk', sans-serif;
    font-size: 23px;
    margin-bottom: 8px;
}

.summary-subtitle {
    font-size: 13px;
    color: var(--muted);
    margin-bottom: 25px;
}

.summary-visual {
    height: 155px;
    border-radius: 15px;
    margin-bottom: 25px;
    display: grid;
    place-items: center;
    background:
        radial-gradient(circle at center, rgba(181,255,53,.16), transparent 60%),
        linear-gradient(135deg, #1b2918, #0a100a);
    border: 1px solid #293829;
    font-size: 65px;
    color: var(--green);
}

.summary-row {
    display: flex;
    justify-content: space-between;
    gap: 12px;
    padding: 15px 0;
    border-bottom: 1px solid #273027;
    font-size: 13px;
}

.summary-row span {
    color: var(--muted);
}

.summary-row strong {
    text-align: right;
    color: #e8f1e4;
}

.total-row {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 25px;
}

.total-row span {
    color: var(--muted);
    font-size: 13px;
}

.total-row strong {
    font-family: 'Space Grotesk', sans-serif;
    color: var(--green);
    font-size: 30px;
}

.note {
    margin-top: 25px;
    padding: 15px;
    border-radius: 12px;
    background: rgba(181,255,53,.05);
    border: 1px solid rgba(181,255,53,.13);
    font-size: 12px;
    line-height: 1.7;
    color: #aab7a5;
}

.note span {
    color: var(--green);
}

.footer {
    text-align: center;
    padding: 25px;
    border-top: 1px solid #202720;
    font-size: 12px;
    color: #778375;
}

.footer strong {
    color: var(--green);
}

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

@media(max-width: 900px) {
    .booking-layout {
        grid-template-columns: 1fr;
    }

    .summary-card {
        position: static;
    }
}

@media(max-width: 600px) {
    .navbar {
        padding: 0 20px;
    }

    .nav-links {
        gap: 12px;
    }

    .nav-links a {
        font-size: 12px;
    }

    .profile {
        display: none;
    }

    .container {
        padding: 35px 15px;
    }

    .booking-card, .summary-card {
        padding: 20px;
    }

    .form-grid {
        grid-template-columns: 1fr;
    }

    .full {
        grid-column: auto;
    }

    .station-grid {
        grid-template-columns: 1fr;
    }

    .connector-options {
        grid-template-columns: 1fr;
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
        <a href="dashboard.jsp">Dashboard</a>
        <a href="booking.jsp" style="color:#b5ff35">Booking</a>
    </div>

    <div class="profile">⚡ <%= userName %></div>
</nav>

<div class="container">

    <div class="page-heading">
        <div class="tag">VoltGo Smart Mobility</div>
        <h1>Power up your <span>journey.</span></h1>
        <p>Book your EV charging session in seconds. Select your station, connector and preferred time to get ready for your next drive.</p>
    </div>

    <div class="booking-layout">

        <div class="booking-card">

            <div class="card-heading">
                <div class="heading-icon">⚡</div>
                <div>
                    <h2>Reserve a charging slot</h2>
                    <p>Enter your charging preferences below</p>
                </div>
            </div>

            <form action="BookingServlet" method="post" id="bookingForm">

                <div class="form-grid">

                    <div class="field full">
                        <label>Select Charging Station</label>

                        <div class="station-grid">

                            <label class="station-option selected">
                                <input type="radio" name="station" value="VoltGo Green Hub" checked>
                                <div class="station-name">VoltGo Green Hub</div>
                                <div class="station-location">Central charging station</div>
                                <div class="station-meta">
                                    <strong>₹18 / kWh</strong>
                                    <span>⚡ Fast Charge</span>
                                </div>
                            </label>

                            <label class="station-option">
                                <input type="radio" name="station" value="VoltGo City Charge">
                                <div class="station-name">VoltGo City Charge</div>
                                <div class="station-location">Urban charging point</div>
                                <div class="station-meta">
                                    <strong>₹15 / kWh</strong>
                                    <span>⚡ Standard</span>
                                </div>
                            </label>

                            <label class="station-option">
                                <input type="radio" name="station" value="VoltGo Highway Hub">
                                <div class="station-name">VoltGo Highway Hub</div>
                                <div class="station-location">Highway charging station</div>
                                <div class="station-meta">
                                    <strong>₹20 / kWh</strong>
                                    <span>⚡ Ultra Fast</span>
                                </div>
                            </label>

                            <label class="station-option">
                                <input type="radio" name="station" value="VoltGo Eco Point">
                                <div class="station-name">VoltGo Eco Point</div>
                                <div class="station-location">Eco-friendly charging zone</div>
                                <div class="station-meta">
                                    <strong>₹16 / kWh</strong>
                                    <span>⚡ Smart Charge</span>
                                </div>
                            </label>

                        </div>
                    </div>

                    <div class="field full">
                        <label>Charging Connector</label>

                        <div class="connector-options">
                            <label class="connector active">
                                <input type="radio" name="connector" value="CCS2" checked>
                                <strong>⚡</strong>
                                CCS2
                            </label>

                            <label class="connector">
                                <input type="radio" name="connector" value="Type 2">
                                <strong>🔌</strong>
                                Type 2
                            </label>

                            <label class="connector">
                                <input type="radio" name="connector" value="CHAdeMO">
                                <strong>⚡</strong>
                                CHAdeMO
                            </label>
                        </div>
                    </div>

                    <div class="field">
                        <label for="vehicle">Vehicle Model</label>
                        <input type="text" id="vehicle" name="vehicle" placeholder="e.g. Tata Nexon EV" required>
                    </div>

                    <div class="field">
                        <label for="vehicleNumber">Vehicle Number</label>
                        <input type="text" id="vehicleNumber" name="vehicleNumber" placeholder="TN 00 AB 1234" required>
                    </div>

                    <div class="field">
                        <label for="bookingDate">Booking Date</label>
                        <input type="date" id="bookingDate" name="bookingDate" required>
                    </div>

                    <div class="field">
                        <label for="bookingTime">Preferred Time</label>
                        <input type="time" id="bookingTime" name="bookingTime" required>
                    </div>

                    <div class="field">
                        <label for="duration">Charging Duration</label>
                        <select id="duration" name="duration">
                            <option value="1">1 Hour</option>
                            <option value="2">2 Hours</option>
                            <option value="3">3 Hours</option>
                            <option value="4">4 Hours</option>
                        </select>
                    </div>

                    <div class="field">
                        <label for="units">Estimated Energy (kWh)</label>
                        <input type="number" id="units" name="units" value="20" min="1" max="150" required>
                    </div>

                </div>

                <button type="submit" class="submit-btn">
                    Confirm Charging Booking →
                </button>

            </form>
        </div>

        <div class="summary-card">

            <div class="summary-title">Booking Summary</div>
            <div class="summary-subtitle">Review your charging session</div>

            <div class="summary-visual">⚡</div>

            <div class="summary-row">
                <span>Station</span>
                <strong id="summaryStation">VoltGo Green Hub</strong>
            </div>

            <div class="summary-row">
                <span>Connector</span>
                <strong id="summaryConnector">CCS2</strong>
            </div>

            <div class="summary-row">
                <span>Duration</span>
                <strong id="summaryDuration">1 Hour</strong>
            </div>

            <div class="summary-row">
                <span>Energy</span>
                <strong id="summaryUnits">20 kWh</strong>
            </div>

            <div class="summary-row">
                <span>Rate</span>
                <strong id="summaryRate">₹18 / kWh</strong>
            </div>

            <div class="total-row">
                <span>Estimated Total</span>
                <strong id="summaryTotal">₹360</strong>
            </div>

            <div class="note">
                <span>✦ Smart Charging</span><br>
                This is an estimated price preview. Final charging costs depend on the station's actual tariff and energy delivered.
            </div>

        </div>

    </div>
</div>

<footer class="footer">
    © 2026 <strong>VoltGo</strong> Smart EV Charging System · Powering a greener future
</footer>

<script>
const stationRadios = document.querySelectorAll('input[name="station"]');
const connectorRadios = document.querySelectorAll('input[name="connector"]');
const durationInput = document.getElementById('duration');
const unitsInput = document.getElementById('units');

const stationRates = {
    "VoltGo Green Hub": 18,
    "VoltGo City Charge": 15,
    "VoltGo Highway Hub": 20,
    "VoltGo Eco Point": 16
};

function updateSummary() {
    const selectedStation = document.querySelector('input[name="station"]:checked');
    const selectedConnector = document.querySelector('input[name="connector"]:checked');

    const station = selectedStation.value;
    const connector = selectedConnector.value;
    const duration = durationInput.value;
    const units = Math.max(0, Number(unitsInput.value) || 0);
    const rate = stationRates[station] || 18;
    const total = units * rate;

    document.getElementById('summaryStation').textContent = station;
    document.getElementById('summaryConnector').textContent = connector;
    document.getElementById('summaryDuration').textContent =
        duration + (duration == 1 ? " Hour" : " Hours");
    document.getElementById('summaryUnits').textContent = units + " kWh";
    document.getElementById('summaryRate').textContent = "₹" + rate + " / kWh";
    document.getElementById('summaryTotal').textContent =
        "₹" + total.toLocaleString('en-IN');

    document.querySelectorAll('.station-option').forEach(card => {
        card.classList.toggle(
            'selected',
            card.querySelector('input').checked
        );
    });

    document.querySelectorAll('.connector').forEach(card => {
        card.classList.toggle(
            'active',
            card.querySelector('input').checked
        );
    });
}

stationRadios.forEach(radio => radio.addEventListener('change', updateSummary));
connectorRadios.forEach(radio => radio.addEventListener('change', updateSummary));
durationInput.addEventListener('change', updateSummary);
unitsInput.addEventListener('input', updateSummary);

const dateInput = document.getElementById('bookingDate');
const today = new Date();
const localDate = new Date(today.getTime() - today.getTimezoneOffset() * 60000)
    .toISOString().split('T')[0];

dateInput.min = localDate;
dateInput.value = localDate;

document.getElementById('bookingForm').addEventListener('submit', function(event) {
    const vehicleNumber = document.getElementById('vehicleNumber').value.trim();

    if (vehicleNumber.length < 5) {
        event.preventDefault();
        alert("Please enter a valid vehicle number.");
    }
});

updateSummary();
</script>

</body>
</html>
