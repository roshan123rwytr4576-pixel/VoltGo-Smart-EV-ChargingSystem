
document.addEventListener("DOMContentLoaded", function () {

    // Entrance animation for cards
    document.querySelectorAll(".station-card, .dashboard-card").forEach((card, i) => {
        card.style.animationDelay = (i * 0.12) + "s";
    });

    // Station filtering
    window.filterStations = function () {
        const search = document.getElementById("stationSearch");
        const filter = document.getElementById("stationFilter");

        if (!search || !filter) return;

        const query = search.value.toLowerCase();
        const status = filter.value;

        const cards = document.querySelectorAll(".station-card");
        let visible = 0;

        cards.forEach(card => {
            const name = card.dataset.name.toLowerCase();
            const state = card.dataset.status;

            const matchName = name.includes(query);
            const matchStatus = status === "all" || status === state;

            if (matchName && matchStatus) {
                card.style.display = "";
                visible++;
            } else {
                card.style.display = "none";
            }
        });

        const empty = document.getElementById("noStations");

        if (empty) {
            empty.style.display = visible === 0 ? "block" : "none";
        }
    };

    // Smooth card reveal
    const cards = document.querySelectorAll(".station-card");

    cards.forEach(card => {
        card.addEventListener("mouseenter", function () {
            this.style.zIndex = "2";
        });

        card.addEventListener("mouseleave", function () {
            this.style.zIndex = "1";
        });
    });

});
