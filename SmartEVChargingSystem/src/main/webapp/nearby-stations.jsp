<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>VoltGo | Nearby Charging Stations</title>

    <!-- Leaflet Map CSS -->
    <link rel="stylesheet"
          href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css"/>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: #050805;
            color: #ffffff;
        }

        .navbar {
            padding: 20px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #202820;
            background: #080c08;
            flex-wrap: wrap;
            gap: 15px;
        }

        .logo {
            color: #b5ff35;
            font-size: 28px;
            font-weight: 900;
            text-decoration: none;
        }

        .nav-links {
            display: flex;
            gap: 22px;
            align-items: center;
            flex-wrap: wrap;
        }

        .nav-links a {
            color: #b8c4b8;
            text-decoration: none;
            font-size: 14px;
            transition: .3s;
        }

        .nav-links a:hover {
            color: #b5ff35;
        }

        .hero {
            padding: 45px 7% 25px;
        }

        .tag {
            color: #b5ff35;
            font-size: 12px;
            font-weight: bold;
            letter-spacing: 2px;
            margin-bottom: 15px;
        }

        h1 {
            font-size: clamp(30px, 5vw, 48px);
            margin-bottom: 15px;
        }

        h1 span {
            color: #b5ff35;
        }

        .description {
            color: #9ba79b;
            max-width: 650px;
            line-height: 1.7;
        }

        .controls {
            padding: 20px 7%;
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .search-box {
            flex: 1;
            min-width: 220px;
            padding: 15px 18px;
            border-radius: 12px;
            background: #111711;
            border: 1px solid #263326;
            color: white;
            outline: none;
        }

        .search-box:focus {
            border-color: #b5ff35;
        }

        .btn {
            padding: 14px 22px;
            background: #b5ff35;
            color: #050805;
            border: none;
            border-radius: 12px;
            font-weight: 800;
            cursor: pointer;
            transition: .3s;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 25px rgba(181,255,53,.2);
        }

        .secondary-btn {
            background: #111711;
            color: #b5ff35;
            border: 1px solid #344334;
        }

        .status {
            margin: 10px 7% 20px;
            color: #b5ff35;
            font-size: 14px;
        }

        .map-container {
            margin: 0 7% 40px;
            border: 1px solid #293629;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 0 35px rgba(181,255,53,.05);
        }

        #map {
            height: 580px;
            width: 100%;
            background: #111711;
        }

        .info-section {
            padding: 0 7% 50px;
        }

        .info-card {
            background: #0d120d;
            border: 1px solid #263326;
            padding: 25px;
            border-radius: 16px;
            line-height: 1.8;
            color: #aab5aa;
        }

        .info-card h2 {
            color: #b5ff35;
            margin-bottom: 12px;
        }

        footer {
            text-align: center;
            padding: 25px;
            border-top: 1px solid #202820;
            color: #788578;
            font-size: 13px;
        }

        @media(max-width: 600px) {
            .navbar {
                padding: 18px 5%;
            }

            .hero {
                padding: 35px 5% 20px;
            }

            .controls {
                padding: 20px 5%;
            }

            .map-container {
                margin: 0 5% 30px;
            }

            #map {
                height: 450px;
            }

            .info-section {
                padding: 0 5% 35px;
            }
        }
    </style>
</head>

<body>

<nav class="navbar">
    <a href="index.jsp" class="logo">VoltGo.</a>

    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="stations.jsp">Stations</a>
        <a href="booking.jsp">Booking</a>
        <a href="nearby-stations.jsp">Nearby Map</a>
        <a href="login.jsp">Login</a>
    </div>
</nav>

<section class="hero">

    <div class="tag">VOLTGO SMART NAVIGATION</div>

    <h1>Find EV Chargers <span>Near You.</span></h1>

    <p class="description">
        Discover electric vehicle charging stations around your location.
        Explore the map, find nearby chargers and navigate to your next
        charging destination.
    </p>

</section>

<div class="controls">

    <input type="text"
           id="searchLocation"
           class="search-box"
           placeholder="Search city or location...">

    <button class="btn" onclick="searchPlace()">
        Search Location
    </button>

    <button class="btn secondary-btn" onclick="findMyLocation()">
        📍 Find Near Me
    </button>

</div>

<div class="status" id="status">
    Click Find Near Me to discover nearby charging stations.
</div>
<div style="margin:15px 7%; color:#b5ff35; font-size:14px;">
    ⚡ VoltGo Demo Charging Points

    <span style="color:#aab5aa; margin-left:15px;">
        Green electric icons indicate illustrative station locations
    </span>
</div>
<div class="map-container">
    <div id="map"></div>
</div>

<section class="info-section">

    <div class="info-card">
        <h2>⚡ Nearby Charging Network</h2>

        <p>
            VoltGo helps EV drivers discover charging stations using an
            interactive map. Allow location access to search for charging
            stations around your current position.
        </p>

        <p>
            Select a charging station marker to view available station
            information and open directions in Google Maps.
        </p>
    </div>

</section>

<footer>
    © 2026 VoltGo Smart EV Charging System | Charge Smart. Drive Green.
</footer>

<!-- Leaflet Map JavaScript -->
<script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>

<script>

    // Initialize map
    // Initialize VoltGo Tamil Nadu Map
var map = L.map('map').setView([11.1271, 78.6569], 7);

L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
    maxZoom: 19,
    attribution: '&copy; OpenStreetMap contributors'
}).addTo(map);

var userMarker = null;

// Real nearby stations
var stationMarkers = L.layerGroup().addTo(map);

// Permanent VoltGo demo stations
var defaultStationMarkers = L.layerGroup().addTo(map);
    // VoltGo Tamil Nadu Default Demo Charging Stations
var defaultStations = [

    // Major Cities
    {name:"VoltGo Chennai", city:"Chennai", lat:13.0827, lon:80.2707},
    {name:"VoltGo Vellore", city:"Vellore", lat:12.9165, lon:79.1325},
    {name:"VoltGo Kanchipuram", city:"Kanchipuram", lat:12.8342, lon:79.7036},
    {name:"VoltGo Villupuram", city:"Villupuram", lat:11.9401, lon:79.4861},
    {name:"VoltGo Salem", city:"Salem", lat:11.6643, lon:78.1460},
    {name:"VoltGo Erode", city:"Erode", lat:11.3410, lon:77.7172},
    {name:"VoltGo Coimbatore", city:"Coimbatore", lat:11.0168, lon:76.9558},
    {name:"VoltGo Tiruppur", city:"Tiruppur", lat:11.1085, lon:77.3411},
    {name:"VoltGo Karur", city:"Karur", lat:10.9601, lon:78.0766},
    {name:"VoltGo Namakkal", city:"Namakkal", lat:11.2189, lon:78.1677},
    {name:"VoltGo Trichy", city:"Tiruchirappalli", lat:10.7905, lon:78.7047},
    {name:"VoltGo Thanjavur", city:"Thanjavur", lat:10.7870, lon:79.1378},
    {name:"VoltGo Dindigul", city:"Dindigul", lat:10.3673, lon:77.9803},
    {name:"VoltGo Madurai", city:"Madurai", lat:9.9252, lon:78.1198},
    {name:"VoltGo Sivakasi", city:"Sivakasi", lat:9.4533, lon:77.8024},
    {name:"VoltGo Tirunelveli", city:"Tirunelveli", lat:8.7139, lon:77.7567},
    {name:"VoltGo Thoothukudi", city:"Thoothukudi", lat:8.7642, lon:78.1348},
    {name:"VoltGo Nagercoil", city:"Nagercoil", lat:8.1833, lon:77.4119},
    {name:"VoltGo Kanyakumari", city:"Kanyakumari", lat:8.0883, lon:77.5385},
    {name:"VoltGo Dharmapuri", city:"Dharmapuri", lat:12.1277, lon:78.1579},
    {name:"VoltGo Krishnagiri", city:"Krishnagiri", lat:12.5186, lon:78.2137},
    {name:"VoltGo Hosur", city:"Hosur", lat:12.7409, lon:77.8253},
    {name:"VoltGo Cuddalore", city:"Cuddalore", lat:11.7480, lon:79.7714},
    {name:"VoltGo Nagapattinam", city:"Nagapattinam", lat:10.7672, lon:79.8449},
    {name:"VoltGo Ramanathapuram", city:"Ramanathapuram", lat:9.3639, lon:78.8395},
    {name:"VoltGo Pudukkottai", city:"Pudukkottai", lat:10.3833, lon:78.8001},

    // Approximate highway demo charging points
    {name:"VoltGo Highway Charger 01", city:"Chengalpattu", lat:12.6819, lon:79.9888},
    {name:"VoltGo Highway Charger 02", city:"Tindivanam", lat:12.2340, lon:79.6550},
    {name:"VoltGo Highway Charger 03", city:"Ulundurpet", lat:11.6960, lon:79.3300},
    {name:"VoltGo Highway Charger 04", city:"Perambalur", lat:11.2333, lon:78.8833},
    {name:"VoltGo Highway Charger 05", city:"Manapparai", lat:10.6070, lon:78.4250},
    {name:"VoltGo Highway Charger 06", city:"Melur", lat:10.0320, lon:78.3400},
    {name:"VoltGo Highway Charger 07", city:"Virudhunagar", lat:9.5850, lon:77.9570},
    {name:"VoltGo Highway Charger 08", city:"Kovilpatti", lat:9.1710, lon:77.8700},
    {name:"VoltGo Highway Charger 09", city:"Nanguneri", lat:8.4930, lon:77.6580},

    // Western Highway Corridor
    {name:"VoltGo Highway Charger 10", city:"Palladam", lat:10.9970, lon:77.2960},
    {name:"VoltGo Highway Charger 11", city:"Avinashi", lat:11.1920, lon:77.2680},
    {name:"VoltGo Highway Charger 12", city:"Bhavani", lat:11.4450, lon:77.6830},
    {name:"VoltGo Highway Charger 13", city:"Attur", lat:11.5970, lon:78.6010},

    // Coastal Highway Corridor
    {name:"VoltGo Highway Charger 14", city:"Pondicherry", lat:11.9416, lon:79.8083},
    {name:"VoltGo Highway Charger 15", city:"Chidambaram", lat:11.3990, lon:79.6950},
    {name:"VoltGo Highway Charger 16", city:"Kumbakonam", lat:10.9617, lon:79.3881},
    {name:"VoltGo Highway Charger 17", city:"Tiruvarur", lat:10.7727, lon:79.6368}
];
    // Custom green station icon
    var stationIcon = L.divIcon({
        className: 'voltgo-marker',
        html: '<div style="background:#b5ff35;color:#050805;' +
              'border:3px solid #ffffff;border-radius:50%;' +
              'width:30px;height:30px;text-align:center;' +
              'line-height:24px;font-size:16px;font-weight:bold;">⚡</div>',
        iconSize: [30, 30],
        iconAnchor: [15, 15]
    });
    // DEFAULT VOLTGO CHARGING STATIONS IN TAMIL NADU
// ADD ALL VOLTGO DEFAULT STATIONS
function addDefaultStations() {

    defaultStations.forEach(function(station) {

        var marker = L.marker(
            [station.lat, station.lon],
            { icon: stationIcon }
        );

        marker.bindPopup(`
            <div style="min-width:180px">
                <h3 style="color:#16852b">
                    ⚡ ${station.name}
                </h3>

                <p>VoltGo Demo Charging Station</p>

                <p>Location: ${station.city}, Tamil Nadu</p>

                <p>Status: Available (Demo)</p>

                <a target="_blank"
                   href="https://www.google.com/maps/dir/?api=1&destination=${station.lat},${station.lon}">
                   Get Directions ↗
                </a>
            </div>
        `);

        // Add marker to permanent demo layer
        marker.addTo(defaultStationMarkers);

    });

    // Automatically show all Tamil Nadu stations
    map.fitBounds(defaultStationMarkers.getBounds(), {
        padding: [30, 30]
    });
}

addDefaultStations();
    // Find current user location
    function findMyLocation() {

        if (!navigator.geolocation) {
            document.getElementById("status").innerText =
                "Your browser does not support location services.";
            return;
        }

        document.getElementById("status").innerText =
            "Getting your location... Please allow GPS permission.";

        navigator.geolocation.getCurrentPosition(

            function(position) {

                var lat = position.coords.latitude;
                var lon = position.coords.longitude;

                map.setView([lat, lon], 14);

                if (userMarker) {
                    map.removeLayer(userMarker);
                }

                userMarker = L.marker([lat, lon]).addTo(map);

                userMarker.bindPopup(
                    "<b>You are here 📍</b>"
                ).openPopup();

                document.getElementById("status").innerText =
                    "Location detected! Searching for nearby EV charging stations...";

                loadNearbyStations(lat, lon);
            },

            function(error) {

                document.getElementById("status").innerText =
                    "Location access denied or unavailable. " +
                    "Allow location permission and try again.";
            },

            {
                enableHighAccuracy: true,
                timeout: 15000
            }
        );
    }

    // Search real OpenStreetMap charging station data
    function loadNearbyStations(lat, lon) {

        stationMarkers.clearLayers();

        var query =
            '[out:json][timeout:25];' +
            'node["amenity"="charging_station"](around:15000,' +
            lat + ',' + lon + ');' +
            'way["amenity"="charging_station"](around:15000,' +
            lat + ',' + lon + ');' +
            'relation["amenity"="charging_station"](around:15000,' +
            lat + ',' + lon + ');' +
            'out center;';

        var url =
            'https://overpass-api.de/api/interpreter?data=' +
            encodeURIComponent(query);

        fetch(url)

            .then(function(response) {
                if (!response.ok) {
                    throw new Error("Map service unavailable");
                }
                return response.json();
            })

            .then(function(data) {

                var count = 0;

                data.elements.forEach(function(station) {

                    var stationLat = station.lat || station.center.lat;
                    var stationLon = station.lon || station.center.lon;

                    var tags = station.tags || {};

                    var name = tags.name || "EV Charging Station";
                    var operator = tags.operator || "Operator not listed";
                    var sockets = tags["socket:type2"] ||
                                  tags["socket:ccs"] ||
                                  tags["socket:chademo"] ||
                                  "Check connector details";

                    var marker = L.marker(
                        [stationLat, stationLon],
                        { icon: stationIcon }
                    ).addTo(stationMarkers);

                    var directions =
                        "https://www.google.com/maps/dir/?api=1&destination=" +
                        stationLat + "," + stationLon;

                    marker.bindPopup(
                        "<div style='min-width:180px'>" +
                        "<h3 style='color:#16852b'>" + name + "</h3>" +
                        "<p><b>Operator:</b> " + operator + "</p>" +
                        "<p><b>Connector:</b> " + sockets + "</p>" +
                        "<br><a target='_blank' href='" + directions +
                        "'>Get Directions ↗</a></div>"
                    );

                    count++;
                });

                document.getElementById("status").innerText =
                    count + " charging station(s) found within approximately 15 km.";
            })

            .catch(function(error) {

                document.getElementById("status").innerText =
                    "Unable to load charging stations. Check your internet " +
                    "connection or try again later.";
            });
    }

    // Search city or place using OpenStreetMap Nominatim
    function searchPlace() {

        var place = document.getElementById("searchLocation").value;

        if (place.trim() === "") {
            alert("Please enter a city or location.");
            return;
        }

        document.getElementById("status").innerText =
            "Searching for location...";

        fetch(
            "https://nominatim.openstreetmap.org/search?format=json&q=" +
            encodeURIComponent(place)
        )

        .then(function(response) {
            return response.json();
        })

        .then(function(data) {

            if (data.length === 0) {
                document.getElementById("status").innerText =
                    "Location not found. Try another search.";
                return;
            }

            var lat = parseFloat(data[0].lat);
            var lon = parseFloat(data[0].lon);

            map.setView([lat, lon], 14);

            document.getElementById("status").innerText =
                "Location found! Searching charging stations nearby...";

            loadNearbyStations(lat, lon);
        })

        .catch(function(error) {

            document.getElementById("status").innerText =
                "Location search failed. Please try again.";
        });
    }

</script>

</body>
</html>