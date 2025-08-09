// Questo script è solo per la logica di rimozione sulla pagina wishlist.jsp
document.addEventListener('DOMContentLoaded', () => {
    document.querySelectorAll('.remove-from-wishlist').forEach(button => {
        button.addEventListener('click', function() {
            const productId = this.dataset.productId;
            const itemElement = document.getElementById(`wishlistItem-${productId}`);

            if (confirm(`Sei sicuro di voler rimuovere questo prodotto dalla wishlist?`)) {
                // Utilizza URLSearchParams per maggiore robustezza e codifica automatica
                const url = new URL('wishlist', window.location.origin);
                url.searchParams.append('action', 'remove');
                url.searchParams.append('productId', productId);

                fetch(url.toString())
                    .then(response => response.text())
                    .then(data => {
                        if (data === "removed") {
                            if (itemElement) {
                                itemElement.remove();
                                alert('Prodotto rimosso dalla wishlist.');

                                // Controlla se la wishlist è diventata vuota dopo la rimozione
                                const wishlistGrid = document.querySelector('.wishlist-grid');
                                if (wishlistGrid && wishlistGrid.children.length === 0) {
                                    const emptyMessage = document.createElement('p');
                                    emptyMessage.className = 'empty-wishlist';
                                    emptyMessage.textContent = 'La tua wishlist è vuota. Inizia ad aggiungere alcuni prodotti!';

                                    if (wishlistGrid.parentNode) {
                                        wishlistGrid.parentNode.insertBefore(emptyMessage, wishlistGrid);
                                        wishlistGrid.remove(); // Rimuovi la griglia vuota
                                    } else {
                                        document.querySelector('.wishlist-page-content').appendChild(emptyMessage);
                                    }
                                }
                            }
                        } else {
                            alert(`Errore nella rimozione: ${data}`);
                        }
                    })
                    .catch(error => { // <-- Questa riga era il punto critico
                        console.error('Errore AJAX rimozione wishlist:', error);
                        alert('Si è verificato un errore durante la rimozione dalla wishlist.');
                    });
            } // <-- Questa graffa chiude il blocco if(confirm(...))
        });
    });
});