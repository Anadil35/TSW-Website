<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Recupera l'utente dalla sessione
    model.Customer utente = (model.Customer) session.getAttribute("utente");
    // Recupera lo stato di isAdmin dalla sessione
    Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Game&Fun</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">

    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="css/mediaquerry.css">
    <link rel="stylesheet" href="css/chatbot.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/header.css">

    <link rel="stylesheet" href="css/carousel.css">
    <link rel="stylesheet" href="css/search.css">     <%-- Stili per la barra di ricerca, i risultati e la lente --%>
</head>
<body>

<%-- Inclusione dell'header JSP (contiene la barra di ricerca e la logica login/nome utente) --%>
<jsp:include page="header.jsp" />

<div class="page-wrapper">
    <div class="carousel-container">
        <div class="carousel-slides">
            <%-- Immagine 1: Nintendo Switch - Link accorciato --%>
            <a href="https://www.amazon.it/Console-Nintendo-Switch-digitale-incluso/dp/B0F2JCL3NZ/" target="_blank" rel="noopener noreferrer">
                <img src="images/switch.png" class="active" alt="Nintendo Switch">
            </a>
            <%-- Immagine 2: PlayStation 5 - Link accorciato --%>
            <a href="https://www.amazon.it/Playstation-Console-Edizione-Standard-Slim/dp/B0CLT54ZNZ/" target="_blank" rel="noopener noreferrer">
                <img src="images/ps5.png" alt="PlayStation 5">
            </a>
            <%-- Immagine 3: Lost Soul Aside - Link accorciato --%>
            <a href="https://www.youtube.com/watch?v=b9a8OAItXic" target="_blank" rel="noopener noreferrer">
                <img src="images/last.png" alt="Lost Soul Aside">
            </a>
        </div>

        <div class="arrow left">&#10094;</div>
        <div class="arrow right">&#10095;</div>

        <div class="dots">
            <span class="active"></span>
            <span></span>
            <span></span>
        </div>
    </div>

    <div class="banner">
        <div style="display: flex; align-items: center; gap: 20px;">
            <div class="catalogo-image" style="flex-shrink: 0;">
                <%-- Questa immagine del catalogo sembra mancare nel tuo codice originale,
                     assicurati di avere un'immagine o di rimuovere questo div se non serve. --%>
            </div>
            <div class="bottom-section" style="flex-grow: 1;">
                CATALOGO
                <div class="line"></div>
            </div>
        </div>

        <div class="catalogo-sezione">
            <div class="catalogo-gallery">
                <div class="catalogo-item">
                    <a href="videogioco?titolo=Spider-man 2">
                        <img src="images/spideruno.png" alt="Spider-Man 2">
                    </a>
                </div>
                <div class="catalogo-item">
                    <a href="videogioco?titolo=Crash Bandicoot">
                        <img src="images/crash.png" alt="Crash">
                    </a>
                </div>
                <div class="catalogo-item">
                    <a href="videogioco?titolo=Doom">
                        <img src="images/doom.png" alt="Doom">
                    </a>
                </div>
                <div class="catalogo-item">
                    <a href="videogioco?titolo=Animal Crossing: New Horizons">
                        <img src="images/crossuno.png" alt="Animal Crossing: New Horizons">
                    </a>
                </div>
                <div class="catalogo-item">
                    <a href="catalogo" title="Mostra il Catalogo Completo">
                        <img src="images/mostra_cat.png" alt="Mostra Catalogo" class="show-catalog-image-button">
                    </a>
                </div>
            </div>
            <div class="trustpilot">
                <img src="images/trustpilot.png" alt="Trustpilot">
            </div>
        </div>
    </div>
</div>

<button id="chatButton">
    <img src="images/chat_ico.png" alt="Apri chat">
</button>

<div id="chatContainer">
    <div id="chatHeader">
        <span>Assistenza Clienti</span>
        <button id="closeChat">&times;</button>
    </div>
    <div id="chatMessages">
        <div class="message bot-message">Ciao! Sono il tuo assistente virtuale. Come posso aiutarti oggi? Puoi chiedere informazioni su ordini, spedizioni, resi, o altro.</div>
    </div>
    <div id="chatInputContainer">
        <input type="text" id="chatInput" placeholder="Scrivi il tuo messaggio...">
        <button id="sendButton">Invia</button>
    </div>
</div>

<%-- Inclusione del footer JSP --%>
<jsp:include page="footer.jsp" />

<%-- Rimosso: Login Popup HTML --%>

<script src="js/carousel.js"></script> <%-- Corretto nome file --%>
<script src="js/chat.js"></script>
<script src="js/searchBar.js"></script>    <%-- Script per la barra di ricerca --%>
<%-- Rimosso: <script src="js/login_popup.js"></script> --%>

</body>
</html>