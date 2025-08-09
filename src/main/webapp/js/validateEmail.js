document.getElementById("email").addEventListener("input", function () {
    const email = this.value;

    if (email.length > 5 && email.includes("@")) {
        fetch("check-email?email=" + encodeURIComponent(email))
            .then(response => response.json())
            .then(data => {
                const feedback = document.getElementById("email-feedback");
                if (data.exists) {
                    feedback.textContent = "Email già registrata.";
                } else {
                    feedback.textContent = "";
                }
            });
    }
});