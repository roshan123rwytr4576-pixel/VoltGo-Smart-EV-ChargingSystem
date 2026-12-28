
document.addEventListener("DOMContentLoaded", function () {

    // Reveal elements when they enter the screen
    const revealElements = document.querySelectorAll(".animate-up");

    if ("IntersectionObserver" in window) {
        const observer = new IntersectionObserver(function (entries) {
            entries.forEach(function (entry) {
                if (entry.isIntersecting) {
                    entry.target.classList.add("visible");
                    observer.unobserve(entry.target);
                }
            });
        }, { threshold: 0.15 });

        revealElements.forEach(function (element) {
            observer.observe(element);
        });
    } else {
        revealElements.forEach(function (element) {
            element.classList.add("visible");
        });
    }

    // Show/hide password
    document.querySelectorAll(".show-password").forEach(function (button) {
        button.addEventListener("click", function () {
            const input = button.parentElement.querySelector("input");

            if (input.type === "password") {
                input.type = "text";
                button.textContent = "Hide";
            } else {
                input.type = "password";
                button.textContent = "Show";
            }
        });
    });

    // Station search and filters
    const search = document.getElementById("stationSearch");
    const chargerFilter = document.getElementById("chargerFilter");
    const speedFilter = document.getElementById("speedFilter");
    const stationCards = document.querySelectorAll(".station-item");
    const resultCount = document.getElementById("resultCount");

    function filterStations() {
        let count = 0;

        stationCards.forEach(function (item) {
            const name = item.dataset.name.toLowerCase();
            const location = item.dataset.location.toLowerCase();
            const charger = item.dataset.charger;
            const speed = item.dataset.speed;

            const query = search ? search.value.toLowerCase() : "";
            const selectedCharger = chargerFilter ? chargerFilter.value : "all";
            const selectedSpeed = speedFilter ? speedFilter.value : "all";

            const matchesSearch =
                name.includes(query) || location.includes(query);

            const matchesCharger =
                selectedCharger === "all" || charger === selectedCharger;

            const matchesSpeed =
                selectedSpeed === "all" || speed === selectedSpeed;

            if (matchesSearch && matchesCharger && matchesSpeed) {
                item.style.display = "";
                count++;
            } else {
                item.style.display = "none";
            }
        });

        if (resultCount) {
            resultCount.textContent = count + " charging stations found";
        }
    }

    if (search) search.addEventListener("input", filterStations);
    if (chargerFilter) chargerFilter.addEventListener("change", filterStations);
    if (speedFilter) speedFilter.addEventListener("change", filterStations);

});
