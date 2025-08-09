document.addEventListener('DOMContentLoaded', function() {
    const ratingStarsContainer = document.querySelector('.rating-stars');

    if (!ratingStarsContainer) {
        return;
    }

    const stars = ratingStarsContainer.querySelectorAll('i');
    // Rimosso: const ratingText = ratingStarsContainer.querySelector('.rating-text');

    let currentRating = parseInt(ratingStarsContainer.dataset.currentRating || 0);

    function updateStars(ratingToDisplay) {
        stars.forEach(star => {
            const starValue = parseInt(star.dataset.value);
            if (starValue <= ratingToDisplay) {
                star.classList.remove('fa-regular');
                star.classList.add('fa-solid');
            } else {
                star.classList.remove('fa-solid');
                star.classList.add('fa-regular');
            }
        });
    }

    // Inizializza le stelle in base alla valutazione corrente
    updateStars(currentRating);
    // Rimosso il codice per l'inizializzazione del ratingText

    stars.forEach(star => {
        const starValue = parseInt(star.dataset.value); // Ottieni il valore della stella

        // Evento mouseover: riempi le stelle e aggiorna il tooltip (title)
        star.addEventListener('mouseover', function() {
            const hoverRating = parseInt(this.dataset.value);
            updateStars(hoverRating);
            // Imposta il tooltip per l'intera riga delle stelle
            ratingStarsContainer.title = `${hoverRating} stelle`;
        });

        // Evento click: imposta la valutazione selezionata e aggiorna il tooltip
        star.addEventListener('click', function() {
            currentRating = parseInt(this.dataset.value);
            ratingStarsContainer.dataset.currentRating = currentRating;
            updateStars(currentRating);
            // Imposta il tooltip per l'intera riga delle stelle al click
            ratingStarsContainer.title = `${currentRating} stelle`;

            console.log("Valutazione utente: " + currentRating + " stelle");
            // Qui andrebbe il codice per inviare la valutazione al backend
        });
    });

    // Evento mouseout: ripristina l'aspetto delle stelle e svuota il tooltip
    ratingStarsContainer.addEventListener('mouseout', function() {
        updateStars(currentRating);
        // Svuota il tooltip quando il mouse esce dal contenitore
        ratingStarsContainer.title = '';
    });
});