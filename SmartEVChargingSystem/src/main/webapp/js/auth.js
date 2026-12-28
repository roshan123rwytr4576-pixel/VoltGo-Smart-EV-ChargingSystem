
function togglePassword(id, button) {
    const input = document.getElementById(id);

    if (input.type === "password") {
        input.type = "text";
        button.textContent = "HIDE";
    } else {
        input.type = "password";
        button.textContent = "SHOW";
    }
}

function validateRegister() {
    const password = document.getElementById("password").value;
    const confirmPassword = document.getElementById("confirmPassword").value;
    const phone = document.getElementById("phone").value;

    if (password.length < 8) {
        alert("Password must contain at least 8 characters.");
        return false;
    }

    if (password !== confirmPassword) {
        alert("Passwords do not match!");
        return false;
    }

    if (!/^[0-9]{10}$/.test(phone)) {
        alert("Enter a valid 10-digit phone number.");
        return false;
    }

    return true;
}

// Floating electric particles

document.addEventListener("DOMContentLoaded", function () {

    const container = document.getElementById("particles");

    if (container) {
        for (let i = 0; i < 35; i++) {

            const particle = document.createElement("div");

            particle.className = "particle";

            particle.style.left = Math.random() * 100 + "%";

            particle.style.animationDuration =
                (8 + Math.random() * 15) + "s";

            particle.style.animationDelay =
                (-Math.random() * 15) + "s";

            particle.style.opacity =
                (0.1 + Math.random() * 0.4);

            container.appendChild(particle);
        }
    }

    // Input floating glow

    document.querySelectorAll(".input-wrapper input").forEach(input => {

        input.addEventListener("focus", function () {
            this.parentElement.classList.add("focused");
        });

        input.addEventListener("blur", function () {
            this.parentElement.classList.remove("focused");
        });

    });

});

document.addEventListener("DOMContentLoaded", function () {

    const password = document.getElementById("password");
    const bar = document.getElementById("strengthBar");
    const text = document.getElementById("strengthText");

    if (!password || !bar || !text) return;

    password.addEventListener("input", function () {

        const value = this.value;
        let score = 0;

        if (value.length >= 8) score++;
        if (/[A-Z]/.test(value)) score++;
        if (/[a-z]/.test(value)) score++;
        if (/[0-9]/.test(value)) score++;
        if (/[^A-Za-z0-9]/.test(value)) score++;

        const levels = [
            {width:"0%", color:"#333", label:"Not entered"},
            {width:"20%", color:"#ff4545", label:"Very weak"},
            {width:"40%", color:"#ff8b35", label:"Weak"},
            {width:"60%", color:"#ffd34e", label:"Fair"},
            {width:"80%", color:"#a4ef35", label:"Strong"},
            {width:"100%", color:"#b5ff35", label:"Very strong"}
        ];

        const level = levels[score];

        bar.style.width = level.width;
        bar.style.background = level.color;

        text.textContent = "Password strength: " + level.label;
        text.style.color = level.color;
    });

});
