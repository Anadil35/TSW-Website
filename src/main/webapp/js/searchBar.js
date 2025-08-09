document.addEventListener('DOMContentLoaded', function () {
    const searchBar = document.getElementById('searchBar');
    const resultsBox = document.getElementById('results');

    searchBar.addEventListener('input', function () {
        const query = searchBar.value.trim();
        if (query.length >= 2) {
            fetch(`searchServlet?query=${encodeURIComponent(query)}`)
                .then(response => response.json())
                .then(data => {
                    resultsBox.innerHTML = ""; // Pulisce i risultati precedenti
                    if (data.length > 0) {
                        data.forEach(product => {
                            const item = document.createElement('div');
                            item.className = 'search-result';
                            // *** MODIFICA IMPORTANTE QUI: Aggiunto <img> e <h3> ***
                            item.innerHTML = `
                                <a href="videogioco?titolo=${encodeURIComponent(product.titolo)}">
                                    <img src="${product.copertina}" alt="${product.titolo}">
                                    <h3>${product.titolo}</h3>
                                </a>
                            `;
                            // ******************************************************
                            resultsBox.appendChild(item);
                        });
                        resultsBox.style.display = "block"; // Mostra la casella dei risultati
                    } else {
                        // Nessun risultato trovato
                        resultsBox.innerHTML = "<div class='search-result no-results'>Nessun risultato trovato.</div>";
                        resultsBox.style.display = "block"; // Mostra la casella anche senza risultati
                    }
                })
                .catch(error => {
                    console.error('Errore durante la ricerca:', error);
                    resultsBox.innerHTML = "<div class='search-result error-message'>Si è verificato un errore durante la ricerca.</div>";
                    resultsBox.style.display = "block";
                });
        } else {
            resultsBox.style.display = "none"; // Nasconde la casella se la query è troppo corta
        }
    });

    // Nascondi i risultati quando si clicca fuori
    document.addEventListener('click', function (e) {
        if (!resultsBox.contains(e.target) && e.target !== searchBar) {
            resultsBox.style.display = "none";
        }
    });
});