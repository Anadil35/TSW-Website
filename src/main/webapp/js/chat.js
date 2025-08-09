// Questo è il tuo script esistente per il carosello
// Nota: questa parte del codice viene eseguita solo se gli elementi del carosello sono presenti.
// In videogioco.jsp non ci sono, quindi non causerà errori ma non farà nulla.
let slideIndex = 1;
// Non chiamare showSlides(slideIndex) e autoSlide() globalmente,
// ma solo se gli elementi del carosello esistono per evitare errori su pagine senza carosello.

// Funzioni del carosello (possono rimanere qui, ma è meglio chiamarle condizionalmente)
function nextSlide() {
    // ... (resta invariato) ...
}

function prevSlide() {
    // ... (resta invariato) ...
}

function currentSlide(n) {
    // ... (resta invariato) ...
}

function showSlides(n) {
    let slides = document.querySelectorAll('.carousel img');
    let dots = document.querySelectorAll('.carousel .dots span');
    if (slides.length === 0) return; // Aggiungi questo controllo
    if (n > slides.length) { slideIndex = 1; }
    if (n < 1) { slideIndex = slides.length; }
    slides.forEach((slide, index) => {
        slide.style.display = 'none';
        slide.style.opacity = '0';
        dots[index].classList.remove('active');
    });
    slides[slideIndex - 1].style.display = 'block';
    setTimeout(() => {
        slides[slideIndex - 1].style.opacity = '1';
    }, 10);
    dots[slideIndex - 1].classList.add('active');
}

function autoSlide() {
    let slides = document.querySelectorAll('.carousel img');
    if (slides.length === 0) return; // Aggiungi questo controllo
    nextSlide();
    setTimeout(autoSlide, 5000);
}

// *** MODIFICA IMPORTANTE QUI: INCAPSULA LA LOGICA DI INIZIALIZZAZIONE NEL DOMContentLoaded ***
document.addEventListener('DOMContentLoaded', (event) => {
    // Questo codice verrà eseguito solo quando l'intero DOM è stato caricato.

    // Codice per il carosello (esegui solo se gli elementi sono presenti)
    const carouselExists = document.querySelector('.carousel') !== null;
    if (carouselExists) {
        showSlides(slideIndex);
        autoSlide();
    }


    // INIZIO SCRIPT JAVASCRIPT PER LA CHAT
    const chatButton = document.getElementById('chatButton');
    const chatContainer = document.getElementById('chatContainer');
    const closeChatButton = document.getElementById('closeChat');
    const chatMessages = document.getElementById('chatMessages');
    const chatInput = document.getElementById('chatInput');
    const sendButton = document.getElementById('sendButton');

    // **VERIFICA AGGIUNTA:** Assicurati che gli elementi della chat esistano
    if (chatButton && chatContainer) { // Controlla solo questi due elementi chiave
        const customerServiceEmail = 'info@gameandfun.com';
        const whatsappNumber = '+39 332343555';
        const phoneNumber = '+39 0818425533';

        // Funzione per salvare lo stato della chat nel localStorage
        function saveChatState(isOpen) {
            localStorage.setItem('chatOpen', isOpen ? 'true' : 'false');
        }

        // Funzione per caricare lo stato della chat dal localStorage e applicarlo
        function loadChatState() {
            const chatWasOpen = localStorage.getItem('chatOpen');
            if (chatWasOpen === 'true') {
                chatContainer.style.display = 'flex';
                chatButton.style.display = 'none';
            } else {
                chatContainer.style.display = 'none';
                chatButton.style.display = 'flex';
            }
        }

        // Carica lo stato della chat all'avvio della pagina
        loadChatState();

        // Mappa di parole chiave e risposte automatiche
        const responses = {
            "ciao": "Ciao! Come posso aiutarti?",
            "salve": "Salve! Sono qui per assisterti.",
            "ordine": "Per informazioni sul tuo ordine, per favore, fornisci il numero d'ordine. Se non trovi la risposta, puoi sempre contattarci via email o telefono.",
            "spedizione": "Le spedizioni impiegano solitamente 3-5 giorni lavorativi. Puoi tracciare il tuo pacco con il codice che ti abbiamo inviato. Se hai problemi, contatta il supporto.",
            "reso": "Per effettuare un reso, visita la sezione 'Resi e Rimborsi' sul nostro sito. Se hai bisogno di assistenza specifica, invia un'email a " + customerServiceEmail + ", o contattaci via WhatsApp al " + whatsappNumber + " o al telefono " + phoneNumber + ".",
            "pagamento": "Accettiamo pagamenti con carta di credito (Visa, Mastercard, American Express), PayPal e bonifico bancario. Hai avuto problemi con un pagamento? Contattaci per assistenza.",
            "contatto": `Certo! Puoi contattarci tramite:<br>Email: <a href="mailto:${customerServiceEmail}">${customerServiceEmail}</a><br>WhatsApp: <a href="https://wa.me/${whatsappNumber.replace(/\s/g, '').replace('+', '')}">${whatsappNumber}</a><br>Telefono: <a href="tel:${phoneNumber}">${phoneNumber}</a>. Rispondiamo il prima possibile!`,
            "grazie": "Prego! Sono felice di esserti stato d'aiuto. C'è altro che posso fare per te?",
            "aiuto": `Descrivi il tuo problema più dettagliatamente, cercherò di aiutarti. Altrimenti, puoi contattarci tramite:<br>Email: <a href="mailto:${customerServiceEmail}">${customerServiceEmail}</a><br>WhatsApp: <a href="https://wa.me/${whatsappNumber.replace(/\s/g, '').replace('+', '')}">${whatsappNumber}</a><br>Telefono: <a href="tel:${phoneNumber}">${phoneNumber}</a>.`,
            "problema": `Descrivi il tuo problema più dettagliatamente, cercherò di aiutarti. Altrimenti, puoi contattarci tramite:<br>Email: <a href="mailto:${customerServiceEmail}">${customerServiceEmail}</a><br>WhatsApp: <a href="https://wa.me/${whatsappNumber.replace(/\s/g, '').replace('+', '')}">${whatsappNumber}</a><br>Telefono: <a href="tel:${phoneNumber}">${phoneNumber}</a>.`,
            "resi": "Per effettuare un reso, visita la sezione 'Resi e Rimborsi' sul nostro sito. Se hai bisogno di assistenza specifica, invia un'email a " + customerServiceEmail + ", o contattaci via WhatsApp al " + whatsappNumber + " o al telefono " + phoneNumber + ".",
            "rimborso": "Per informazioni sui rimborsi, consulta la sezione 'Resi e Rimborsi' sul nostro sito. Se hai bisogno di assistenza specifica, invia un'email a " + customerServiceEmail + ", o contattaci via WhatsApp al " + whatsappNumber + " o al telefono " + phoneNumber + ".",
        };

        // Funzione per mostrare la chat
        chatButton.addEventListener('click', () => {
            chatContainer.style.display = 'flex';
            chatButton.style.display = 'none';
            saveChatState(true);
        });

        // Funzione per nascondere la chat
        closeChatButton.addEventListener('click', () => {
            chatContainer.style.display = 'none';
            chatButton.style.display = 'flex';
            saveChatState(false);
        });

        // Funzione per aggiungere un messaggio alla chat
        function addMessage(text, sender) {
            const messageDiv = document.createElement('div');
            messageDiv.classList.add('message');
            messageDiv.classList.add(sender === 'user' ? 'user-message' : 'bot-message');
            messageDiv.innerHTML = text;
            chatMessages.appendChild(messageDiv);
            chatMessages.scrollTop = chatMessages.scrollHeight;
        }

        // Funzione per ottenere la risposta del bot
        function getBotResponse(userMessage) {
            const lowerCaseMessage = userMessage.toLowerCase();
            for (const keyword in responses) {
                if (lowerCaseMessage.includes(keyword)) {
                    return responses[keyword];
                }
            }
            return `Mi dispiace, non ho capito la tua richiesta. Puoi riformulare o contattarci direttamente tramite:<br>Email: <a href="mailto:${customerServiceEmail}">${customerServiceEmail}</a><br>WhatsApp: <a href="https://wa.me/${whatsappNumber.replace(/\s/g, '').replace('+', '')}">${whatsappNumber}</a><br>Telefono: <a href="tel:${phoneNumber}">${phoneNumber}</a> per assistenza personalizzata.`;
        }

        // Gestione dell'invio del messaggio
        sendButton.addEventListener('click', () => {
            const userText = chatInput.value.trim();
            if (userText !== '') {
                addMessage(userText, 'user');
                chatInput.value = '';

                setTimeout(() => {
                    const botResponse = getBotResponse(userText);
                    addMessage(botResponse, 'bot');
                    chatMessages.scrollTop = chatMessages.scrollHeight;
                }, 500);
            }
        });

        // Permetti l'invio anche con il tasto Enter
        chatInput.addEventListener('keypress', (e) => {
            if (e.key === 'Enter') {
                sendButton.click();
            }
        });
    } // Fine del blocco if (chatButton && chatContainer)
}); // Fine DOMContentLoaded