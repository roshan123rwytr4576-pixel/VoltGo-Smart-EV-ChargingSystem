
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String username = (String) session.getAttribute("name");
    if(username == null) username = "EV Driver";
%>
<!DOCTYPE html>
<html>
<head>
    <title>VoltGo | EV Charging Network</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link rel="stylesheet" href="css/app.css">
    <!-- Leaflet Map CSS -->
    <link rel="stylesheet"
          href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css">

    <script src="js/app.js" defer></script>

    <style>
        .map-section {
            margin: 35px 0;
            background: #101a17;
            border: 1px solid #263d32;
            border-radius: 22px;
            padding: 22px;
            overflow: hidden;
        }

        .map-heading {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 20px;
        }

        .map-heading h2 {
            color: white;
            margin: 5px 0;
        }

        .map-heading p {
            color: #9db5a8;
            font-size: 14px;
        }

        #stationMap {
            height: 550px;
            width: 100%;
            border-radius: 16px;
            z-index: 1;
            background: #dce7e0;
        }

        .map-legend {
            display: flex;
            flex-wrap: wrap;
            gap: 18px;
            margin-top: 17px;
            color: #c1d4c8;
            font-size: 13px;
        }

        .legend-dot {
            display: inline-block;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            margin-right: 6px;
        }

        .ev-map-icon {
            background: transparent;
            border: none;
        }

        .ev-pin {
            width: 42px;
            height: 42px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 23px;
            font-weight: bold;
            border: 3px solid white;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.45);
        }

        .ev-available {
            background: #00c853;
        }

        .ev-busy {
            background: #ff5252;
        }

        .ev-popup {
            font-family: Arial, sans-serif;
            min-width: 180px;
        }

        .ev-popup h3 {
            color: #009b4d;
            margin: 0 0 8px;
        }

        .ev-popup p {
            margin: 6px 0;
        }

        .ev-popup a {
            display: inline-block;
            margin-top: 10px;
            background: #00b956;
            color: white;
            padding: 9px 15px;
            border-radius: 7px;
            text-decoration: none;
            font-weight: bold;
        }

        .map-search-row {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 18px;
        }

        .map-search-row input,
        .map-search-row select {
            padding: 12px 15px;
            border-radius: 10px;
            border: 1px solid #345244;
            background: #17241e;
            color: white;
            flex: 1;
            min-width: 180px;
        }

        .map-search-row button {
            padding: 12px 20px;
            background: #00c853;
            color: #07150c;
            border: none;
            border-radius: 10px;
            font-weight: bold;
            cursor: pointer;
        }

        .map-search-row button:hover {
            background: #48ff91;
        }

        .map-count {
            color: #00e676;
            font-weight: bold;
        }

        @media(max-width:600px) {
            #stationMap {
                height: 420px;
            }

            .map-section {
                padding: 12px;
            }
        }
    </style>
</head>

<body>

<nav class="topbar">
    <a href="index.jsp" class="brand">ϟ VOLT<span>GO</span></a>

    <div class="navlinks">
        <a href="dashboard.jsp">Dashboard</a>
        <a href="stations.jsp" class="active">Stations</a>
        <a href="booking.jsp">Bookings</a>
    </div>

    <div class="profile">
        <div class="avatar">⚡</div>
        <span><%= username %></span>
        <a href="LogoutServlet" class="logout">Logout ↗</a>
    </div>
</nav>

<main class="app-container">

    <section class="station-hero">
        <div>
            <div class="green-label">⚡ POWER YOUR JOURNEY</div>
            <h1>Find your next<br><span>charging station.</span></h1>
            <p>Explore Tamil Nadu's EV charging network and reserve your perfect slot.</p>
        </div>

        <div class="hero-energy">
            <div class="energy-circle">ϟ</div>
            <span class="energy-tag">100% ELECTRIC</span>
        </div>
    </section>

    <!-- MAP SEARCH -->
    <section class="map-section">

        <div class="map-heading">
            <div>
                <div class="green-label">VOLTGO LIVE NETWORK</div>
                <h2>EV Charging <span>Map</span></h2>
                <p>Explore charging locations across Tamil Nadu</p>
            </div>

            <div class="map-count">
                ⚡ <span id="mapCount">13</span> Stations
            </div>
        </div>

        <div class="map-search-row">

            <input type="text"
                   id="mapSearch"
                   placeholder="Search Chennai, Salem, Coimbatore..."
                   oninput="searchMapStation()">

            <select id="mapStatus" onchange="filterMapStations()">
                <option value="all">All Stations</option>
                <option value="available">Available</option>
                <option value="busy">Busy</option>
            </select>

            <button onclick="showAllStations()">
                Show All Stations ↗
            </button>

        </div>

        <!-- LEAFLET MAP -->
        <div id="stationMap" style="height:550px;width:100%;"></div>
        <div class="map-legend">
            <span>
                <i class="legend-dot" style="background:#00c853"></i>
                Available Charging Station
            </span>

            <span>
                <i class="legend-dot" style="background:#ff5252"></i>
                Busy Charging Station
            </span>

            <span>⚡ EV Fast Charging Network</span>
        </div>

    </section>

    <!-- STATION STATS -->
    <section class="station-stats">
        <div class="mini-stat">
            <span class="stat-icon">⚡</span>
            <div><h3 id="totalStat">13</h3><p>Charging Stations</p></div>
        </div>

        <div class="mini-stat">
            <span class="stat-icon">◉</span>
            <div><h3 id="availableStat">9</h3><p>Currently Available</p></div>
        </div>

        <div class="mini-stat">
            <span class="stat-icon">ϟ</span>
            <div><h3>Fast</h3><p>Charging Network</p></div>
        </div>
    </section>

    <!-- STATION CARDS -->
    <div class="section-heading">
        <div>
            <div class="green-label">EXPLORE NETWORK</div>
            <h2>Charging <span>Stations</span></h2>
        </div>
        <span class="live-badge"><i></i> LIVE NETWORK</span>
    </div>

    <section class="station-grid" id="stationGrid">

        <article class="station-card" data-name="VoltGo Central Chennai"
                 data-status="available" data-location="chennai">

            <div class="station-image image-one">
                <span class="station-type">⚡ DC FAST CHARGER</span>
                <span class="availability"><i></i> Available</span>
                <div class="station-art">ϟ</div>
            </div>

            <div class="station-content">
                <h3>VoltGo Central</h3>
                <p class="location">⌖ Chennai, Tamil Nadu</p>

                <div class="station-details">
                    <div><span>POWER</span><b>60 kW</b></div>
                    <div><span>CONNECTOR</span><b>CCS2</b></div>
                    <div><span>PRICE</span><b>₹18/kWh</b></div>
                </div>

                <div class="station-bottom">
                    <span class="distance">◉ Central Location</span>
                    <a href="booking.jsp?station=1" class="book-button">
                        Book Now ↗
                    </a>
                </div>
            </div>
        </article>

        <article class="station-card" data-name="VoltGo Green Park Coimbatore"
                 data-status="available" data-location="coimbatore">

            <div class="station-image image-two">
                <span class="station-type">⚡ DC FAST CHARGER</span>
                <span class="availability"><i></i> Available</span>
                <div class="station-art">ϟ</div>
            </div>

            <div class="station-content">
                <h3>VoltGo Green Park</h3>
                <p class="location">⌖ Coimbatore, Tamil Nadu</p>

                <div class="station-details">
                    <div><span>POWER</span><b>50 kW</b></div>
                    <div><span>CONNECTOR</span><b>CCS2</b></div>
                    <div><span>PRICE</span><b>₹16/kWh</b></div>
                </div>

                <div class="station-bottom">
                    <span class="distance">◉ Green Zone</span>
                    <a href="booking.jsp?station=2" class="book-button">
                        Book Now ↗
                    </a>
                </div>
            </div>
        </article>

        <article class="station-card" data-name="VoltGo Highway Hub Salem"
                 data-status="busy" data-location="salem">

            <div class="station-image image-three">
                <span class="station-type">⚡ ULTRA FAST</span>
                <span class="availability busy"><i></i> Busy</span>
                <div class="station-art">ϟ</div>
            </div>

            <div class="station-content">
                <h3>VoltGo Highway Hub</h3>
                <p class="location">⌖ Salem, Tamil Nadu</p>

                <div class="station-details">
                    <div><span>POWER</span><b>120 kW</b></div>
                    <div><span>CONNECTOR</span><b>CCS2</b></div>
                    <div><span>PRICE</span><b>₹20/kWh</b></div>
                </div>

                <div class="station-bottom">
                    <span class="distance">◉ Highway Network</span>
                    <a href="booking.jsp?station=3" class="book-button">
                        Book Now ↗
                    </a>
                </div>
            </div>
        </article>

    </section>

    <div id="noStations" class="empty-state" style="display:none">
        <h3>No stations found ⚡</h3>
        <p>Try a different location or filter.</p>
    </div>

</main>

<footer class="app-footer">
    © 2026 VoltGo | Smart EV Charging Network
</footer>

<!-- LEAFLET JAVASCRIPT -->
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<script>

    // Initialize Tamil Nadu map
    var map = L.map('stationMap').setView([12.1277, 78.1579], 9);

    // Map tiles
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '&copy; OpenStreetMap contributors',
        maxZoom: 19
    }).addTo(map);

    // Demo charging stations across Tamil Nadu
    // These are sample map locations, not verified operating chargers.
    var stations = [

        {id:1,name:"VoltGo Central",city:"Chennai",lat:13.0827,lng:80.2707,status:"available",power:"60 kW",price:"₹18/kWh"},
        {id:2,name:"VoltGo Green Park",city:"Coimbatore",lat:11.0168,lng:76.9558,status:"available",power:"50 kW",price:"₹16/kWh"},
        {id:3,name:"VoltGo Highway Hub",city:"Salem",lat:11.6643,lng:78.1460,status:"busy",power:"120 kW",price:"₹20/kWh"},
        {id:4,name:"VoltGo Madurai Central",city:"Madurai",lat:9.9252,lng:78.1198,status:"available",power:"60 kW",price:"₹18/kWh"},
        {id:5,name:"VoltGo Trichy Express",city:"Tiruchirappalli",lat:10.7905,lng:78.7047,status:"available",power:"60 kW",price:"₹17/kWh"},
        {id:6,name:"VoltGo Erode Hub",city:"Erode",lat:11.3410,lng:77.7172,status:"available",power:"50 kW",price:"₹16/kWh"},
        {id:7,name:"VoltGo Vellore Fast",city:"Vellore",lat:12.9165,lng:79.1325,status:"busy",power:"80 kW",price:"₹19/kWh"},
        {id:8,name:"VoltGo Tirunelveli",city:"Tirunelveli",lat:8.7139,lng:77.7567,status:"available",power:"50 kW",price:"₹17/kWh"},
        {id:9,name:"VoltGo Thanjavur",city:"Thanjavur",lat:10.7870,lng:79.1378,status:"available",power:"60 kW",price:"₹18/kWh"},
        {id:10,name:"VoltGo Hosur",city:"Hosur",lat:12.7409,lng:77.8253,status:"busy",power:"120 kW",price:"₹20/kWh"},
        {id:11,name:"VoltGo Dindigul",city:"Dindigul",lat:10.3673,lng:77.9803,status:"available",power:"50 kW",price:"₹16/kWh"},
        {id:12,name:"VoltGo Kanyakumari",city:"Kanyakumari",lat:8.0883,lng:77.5385,status:"available",power:"60 kW",price:"₹18/kWh"},
        {id:13,name:"VoltGo Dharmapuri",city:"Dharmapuri",lat:12.1277,lng:78.1579,status:"available",power:"60 kW",price:"₹18/kWh"}
    ];

    // Keep markers so search/filter can control visibility
    var markerObjects = [];

    // Custom EV pointer icon
    function createEVIcon(status) {

        var colorClass = status === "busy"
                        ? "ev-busy"
                        : "ev-available";

        return L.divIcon({

            className: "ev-map-icon",

            html:
                '<div class="ev-pin ' + colorClass + '">' +
                '⚡' +
                '</div>',

            iconSize: [42,42],
            iconAnchor: [21,21],
            popupAnchor: [0,-20]

        });
    }

    // Add all charging station pointers
    stations.forEach(function(station) {

        var marker = L.marker(
            [station.lat, station.lng],
            {icon:createEVIcon(station.status)}
        );

        marker.bindPopup(

            '<div class="ev-popup">' +

            '<h3>⚡ ' + station.name + '</h3>' +

            '<p><b>Location:</b> ' + station.city + '</p>' +

            '<p><b>Power:</b> ' + station.power + '</p>' +

            '<p><b>Price:</b> ' + station.price + '</p>' +

            '<p><b>Status:</b> ' +
            (station.status === "available"
                ? "🟢 Available"
                : "🔴 Busy") +
            '</p>' +

            '<a href="booking.jsp?station=' + station.id + '">' +
            'Book Charging ↗' +
            '</a>' +

            '</div>'

        );

        marker.addTo(map);

        markerObjects.push({
            marker:marker,
            station:station
        });

    });

    // Display all stations and zoom to Tamil Nadu network
    var stationBounds = stations.map(function(s) {
        return [s.lat,s.lng];
    });

    map.fitBounds(stationBounds, {
        padding:[30,30],
        maxZoom: 8
    });

    // Search by station or city
    function searchMapStation() {

        var query = document.getElementById("mapSearch")
                            .value.toLowerCase();

        markerObjects.forEach(function(obj) {

            var station = obj.station;

            var match =
                station.name.toLowerCase().includes(query) ||
                station.city.toLowerCase().includes(query);

            if(match) {
                if(!map.hasLayer(obj.marker)) {
                    obj.marker.addTo(map);
                }
            } else {
                map.removeLayer(obj.marker);
            }

        });

        updateMapCount();
    }

    // Filter available/busy
    function filterMapStations() {

        var status = document.getElementById("mapStatus").value;

        markerObjects.forEach(function(obj) {

            var station = obj.station;

            var match = status === "all" ||
                        station.status === status;

            if(match) {
                if(!map.hasLayer(obj.marker)) {
                    obj.marker.addTo(map);
                }
            } else {
                map.removeLayer(obj.marker);
            }

        });

        updateMapCount();
    }

    // Search and status filter together
    function applyMapFilters() {

        var query = document.getElementById("mapSearch")
                            .value.toLowerCase();

        var status = document.getElementById("mapStatus").value;

        markerObjects.forEach(function(obj) {

            var station = obj.station;

            var nameMatch =
                station.name.toLowerCase().includes(query) ||
                station.city.toLowerCase().includes(query);

            var statusMatch =
                status === "all" ||
                station.status === status;

            if(nameMatch && statusMatch) {
                obj.marker.addTo(map);
            } else {
                map.removeLayer(obj.marker);
            }

        });

        updateMapCount();
    }

    // Combined search
    document.getElementById("mapSearch").addEventListener(
        "input",
        applyMapFilters
    );

    document.getElementById("mapStatus").addEventListener(
        "change",
        applyMapFilters
    );

    // Reset map
    function showAllStations() {

        document.getElementById("mapSearch").value = "";
        document.getElementById("mapStatus").value = "all";

        markerObjects.forEach(function(obj) {
            obj.marker.addTo(map);
        });

        map.fitBounds(stationBounds, {
            padding:[30,30],
            maxZoom: 8
        });

        updateMapCount();
    }

    // Update visible station count
    function updateMapCount() {

        var count = 0;

        markerObjects.forEach(function(obj) {

            if(map.hasLayer(obj.marker)) {
                count++;
            }

        });

        document.getElementById("mapCount").innerText = count;
    }

    // Ensure map renders properly
    setTimeout(function() {
        map.invalidateSize();
    }, 500);

</script>

</body>
</html>
