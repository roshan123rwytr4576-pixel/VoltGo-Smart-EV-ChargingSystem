
function filterStations() {

    let search = document.getElementById("searchInput")
                        .value.toLowerCase();

    let charger = document.getElementById("chargerFilter")
                        .value;

    let speed = document.getElementById("speedFilter")
                        .value;

    let stations = document.querySelectorAll(".station-item");

    let count = 0;

    stations.forEach(function(station) {

        let name = station.dataset.name.toLowerCase();
        let location = station.dataset.location.toLowerCase();
        let type = station.dataset.type;
        let chargingSpeed = station.dataset.speed;

        let searchMatch =
            name.includes(search) || location.includes(search);

        let typeMatch =
            charger === "all" || type === charger;

        let speedMatch =
            speed === "all" || chargingSpeed === speed;

        if(searchMatch && typeMatch && speedMatch) {

            station.style.display = "block";
            count++;

        } else {

            station.style.display = "none";

        }

    });

    document.getElementById("stationCount").innerText =
        count + " Stations Found";

    document.getElementById("noStations").style.display =
        count === 0 ? "block" : "none";
}

document.getElementById("searchInput")
        .addEventListener("input", filterStations);
