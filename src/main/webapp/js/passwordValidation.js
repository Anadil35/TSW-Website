//serve per una maggiore sicurezza

document.addEventListener("DOMContentLoaded", () => {
    const form = document.querySelector("form");
    const passwordInput = document.getElementById("password");
    const requiredInput = document.getElementById("password-requirements");

    passwordInput.addEventListener("focus", () => {
        requiredInput.style.display = "block";
    });
    passwordInput.addEventListener("blur", () => {
        requiredInput.style.display = "none";
    });

    form.addEventListener("submit", function (e) {
        const password = passwordInput.value;
        const existingErrorDiv = document.querySelector(".error-messages");
        const errors = [];

        const minLength = /.{8,}/;
        const upperCase = /[A-Z]/;
        const lowerCase = /[a-z]/;
        const number = /[0-9]/;
        const specialChar = /[!@#\$%\^&\*]/;

        if (!minLength.test(password)) {
            errors.push("La password deve contenere almeno 8 caratteri.");
        }
        if (!upperCase.test(password)) {
            errors.push("La password deve contenere almeno una lettera maiuscola.");
        }
        if (!lowerCase.test(password)) {
            errors.push("La password deve contenere almeno una lettera minuscola.");
        }
        if (!number.test(password)) {
            errors.push("La password deve contenere almeno un numero.");
        }
        if (!specialChar.test(password)) {
            errors.push("La password deve contenere almeno un carattere speciale (!@#$%^&*).");
        }

        if (errors.length > 0) {
            e.preventDefault();

            const errorDiv = existingErrorDiv || document.createElement("div");
            errorDiv.classList.add("error-messages");
            errorDiv.style.color = "red";

            let ul = document.createElement("ul");
            errors.forEach(msg => {
                const li = document.createElement("li");
                li.textContent = msg;
                ul.appendChild(li);
            });

            errorDiv.innerHTML = "";
            errorDiv.appendChild(ul);

            if (!existingErrorDiv) {
                form.appendChild(errorDiv);
            }
        }
    });
});
