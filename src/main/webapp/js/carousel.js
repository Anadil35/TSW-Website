document.addEventListener("DOMContentLoaded", () => {
    // Seleziona tutte le slide (immagini) e i pallini nel carosello
    // CAMBIO QUI: ora le slide sono dentro '.carousel-slides img'
    const slides = document.querySelectorAll(".carousel-slides img");
    const dots = document.querySelectorAll(".dots span");

    // ... Il resto del tuo codice JavaScript rimane uguale ...
    let slideIndex = 0;
    let autoplayInterval;

    if (slides.length === 0) {
        console.warn("Nessuna slide trovata nel carosello. Assicurati che le immagini siano presenti.");
        return;
    }

    function showSlide(index) {
        slideIndex = (index + slides.length) % slides.length;

        slides.forEach(slide => {
            slide.classList.remove("active");
        });

        dots.forEach(dot => {
            dot.classList.remove("active");
        });

        slides[slideIndex].classList.add("active");
        dots[slideIndex].classList.add("active");
    }

    function nextSlide() {
        showSlide(slideIndex + 1);
    }

    function prevSlide() {
        showSlide(slideIndex - 1);
    }

    function currentSlide(n) {
        showSlide(n - 1);
    }

    function startAutoplay() {
        stopAutoplay();
        autoplayInterval = setInterval(nextSlide, 5000);
    }

    function stopAutoplay() {
        clearInterval(autoplayInterval);
    }

    showSlide(0);
    startAutoplay();

    // Gli event listener per le frecce e i pallini non cambiano perché i selettori sono ancora corretti
    document.querySelector(".arrow.left").addEventListener("click", prevSlide);
    document.querySelector(".arrow.right").addEventListener("click", nextSlide);

    dots.forEach((dot, index) => {
        dot.addEventListener("click", () => currentSlide(index + 1));
    });

    const carouselContainer = document.querySelector(".carousel-container");
    if (carouselContainer) {
        carouselContainer.addEventListener("mouseenter", stopAutoplay);
        carouselContainer.addEventListener("mouseleave", startAutoplay);
    }
});