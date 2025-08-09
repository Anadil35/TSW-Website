<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Videogame" %>
<%@ page import="java.util.List" %>


<%
    model.Customer utente = (model.Customer) session.getAttribute("utente");
    Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
%>

<%
    List<Videogame> lista=(List<Videogame>) request.getAttribute("giochi");
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catalogo Videogiochi</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/chatbot.css">
    <link rel="stylesheet" href="css/catalogo.css">
    <link rel="stylesheet" href="css/footer.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="catalogo-header-wrapper">
    <div class="catalogo-header-content">
        <div class="catalogo-image"></div>
        <div class="bottom-section">
            CATALOGO
            <div class="line"></div>
        </div>
    </div>
</div>

<div class="catalogo-sezione">
    <div class="catalogo-gallery">
        <%
            if (lista == null || lista.isEmpty()) {
        %>
        <p style="text-align: center; width: 100%;">Nessun videogioco disponibile al momento.</p>
        <%
        } else {
            for(Videogame v : lista) { %>
        <div class="gioco-card">
            <img src="<%= v.getCopertina() %>" alt="Copertina di <%= v.getTitolo() %>">
            <h3><%= v.getTitolo() %></h3>
            <p><%= v.getGenere() %></p>
            <p class="prezzo"><%= v.getPrezzo() %> €</p>
            <p><%= v.getProduttore() %></p>
            <%-- IL CAMBIAMENTO PRINCIPALE È QUI: PUNTA AL SERVLET --%>
            <a href="videogioco?titolo=<%= v.getTitolo() %>">Scopri di più</a>
        </div>
        <% }
        }
        %>
    </div>
    <div class="back-home-image-container">
        <a href="index.jsp">
            <img src="images/home.png" alt="Torna alla Home" class="back-home-img-btn">
        </a>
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

<jsp:include page="footer.jsp" />


<script src="js/chat.js"></script>

</body>
</html>