
document.addEventListener("DOMContentLoaded", function () {

    // MOBILE NAVIGATION

    const menuButton = document.getElementById("mobileMenu");
    const navLinks = document.querySelector(".landing-links");

    if (menuButton && navLinks) {

        menuButton.addEventListener("click", function () {
            navLinks.classList.toggle("show");
        });

        navLinks.querySelectorAll("a").forEach(link => {
            link.addEventListener("click", function () {
                navLinks.classList.remove("show");
            });
        });
    }

    // SCROLL REVEAL ANIMATION

    const revealElements = document.querySelectorAll(".reveal");

    const observer = new IntersectionObserver(function (entries) {

        entries.forEach(entry => {

            if (entry.isIntersecting) {
                entry.target.classList.add("visible");
                observer.unobserve(entry.target);
            }

        });

    }, {
        threshold: 0.12
    });

    revealElements.forEach(element => {
        observer.observe(element);
    });

    // ANIMATED COUNTERS

    const counters = document.querySelectorAll(".counter");

    const counterObserver = new IntersectionObserver(function (entries) {

        entries.forEach(entry => {

            if (!entry.isIntersecting) return;

            const counter = entry.target;
            const target = Number(counter.dataset.target);

            let current = 0;

            const increment = Math.max(1, Math.ceil(target / 60));

            const timer = setInterval(function () {

                current += increment;

                if (current >= target) {
                    current = target;
                    clearInterval(timer);
                }

                counter.textContent = current;

            }, 25);

            counterObserver.unobserve(counter);

        });

    }, {
        threshold: 0.5
    });

    counters.forEach(counter => {
        counterObserver.observe(counter);
    });

    // FLOATING ELECTRIC PARTICLES

    const particleContainer =
        document.getElementById("landingParticles");

    if (particleContainer) {

        for (let i = 0; i < 35; i++) {

            const particle = document.createElement("div");

            particle.style.position = "fixed";
            particle.style.width = "3px";
            particle.style.height = "3px";
            particle.style.borderRadius = "50%";
            particle.style.background = "#b5ff35";
            particle.style.opacity = Math.random() * 0.4;
            particle.style.left = Math.random() * 100 + "%";
            particle.style.top = Math.random() * 100 + "%";
            particle.style.pointerEvents = "none";
            particle.style.zIndex = "-1";

            particle.animate([
                {
                    transform: "translateY(0px)",
                    opacity: 0.1
                },
                {
                    transform: "translateY(-100px)",
                    opacity: 0.5
                },
                {
                    transform: "translateY(0px)",
                    opacity: 0.1
                }
            ], {
                duration: 4000 + Math.random() * 5000,
                iterations: Infinity,
                delay: Math.random() * 3000
            });

            particleContainer.appendChild(particle);
        }
    }

    // NAVBAR SCROLL EFFECT

    const navbar = document.querySelector(".landing-navbar");

    window.addEventListener("scroll", function () {

        if (window.scrollY > 50) {
            navbar.style.boxShadow =
                "0 10px 40px rgba(0,0,0,.3)";
        } else {
            navbar.style.boxShadow = "none";
        }

    });

});
