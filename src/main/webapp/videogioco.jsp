<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.VideogameDAO" %>
<%@ page import="model.Videogame" %>
<%@ page import="java.util.List" %>
<%@ page import="java.sql.SQLException" %>

<%
  model.Customer utente = (model.Customer) session.getAttribute("utente");
  Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
%>
<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Dettagli Videogioco</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="stylesheet" href="css/home.css">
  <link rel="stylesheet" href="css/header.css">
  <link rel="stylesheet" href="css/search.css">
  <link rel="stylesheet" href="css/chatbot.css">
  <link rel="stylesheet" href="css/spider.css">
  <link rel="stylesheet" href="css/footer.css">

  <style>
    @keyframes pulse-price {
      0% { transform: scale(1); }
      50% { transform: scale(1.05); }
      100% { transform: scale(1); }
    }
    .product-actions-container {
      display: flex;
      gap: 15px;
      align-items: center;
      justify-content: center;
      width: 100%;
    }
    .price-and-actions-wrapper {
      margin-top: 20px;
      text-align: center;
      width: 100%;
    }
    .price-text {
      font-size: 2.5em;
      color: #d10000;
      font-weight: bold;
      margin-bottom: 15px;
      display: block;
      animation: pulse-price 2s infinite ease-in-out;
    }
    .add-to-cart-button img,
    .add-to-wishlist-button img {
      transition: transform 0.3s ease-in-out;
      width: 200px;
      cursor: pointer;
    }
    .add-to-cart-button img:hover,
    .add-to-wishlist-button img:hover {
      transform: scale(1.05);
    }
  </style>
</head>
<body>

<jsp:include page="header.jsp" />

<%
  model.Videogame videogioco = (model.Videogame) request.getAttribute("videogioco");
  if (videogioco == null) {
%>
<div class="main-page-content">
  <div class="product-details" style="text-align: center; padding: 50px;">
    <h1>Gioco non trovato!</h1>
    <p>Spiacenti, il videogioco richiesto non è stato trovato nel nostro catalogo.</p>
    <p><a href="index.jsp" class="add-to-cart-button">Torna alla homepage</a></p>
  </div>
</div>
<%
} else {
%>
<div class="main-page-content">
  <div class="breadcrumb-and-rating-row">
    <div class="breadcrumb-container">
      <a href="index.jsp" class="breadcrumb-item"><strong>Homepage</strong></a>
      <span class="breadcrumb-separator">/</span>
      <span class="breadcrumb-item active"><%= videogioco.getTitolo() %></span>
    </div>
  </div>

  <div class="product-details">
    <div class="product-left-column">
      <img src="<%= videogioco.getCopertina() %>" alt="Copertina di <%= videogioco.getTitolo() %>" />
    </div>

    <div class="product-right-column">
      <div class="title-and-rating-row">
        <h1><%= videogioco.getTitolo() %> - Edizione Disco</h1>
        <div class="rating-stars" data-current-rating="0">
          <i class="fa-regular fa-star" data-value="1"></i>
          <i class="fa-regular fa-star" data-value="2"></i>
          <i class="fa-regular fa-star" data-value="3"></i>
          <i class="fa-regular fa-star" data-value="4"></i>
          <i class="fa-regular fa-star" data-value="5"></i>
        </div>
      </div>
      <p>By <strong><%= videogioco.getProduttore() %></strong></p>

      <div class="product-divider"></div>

      <div class="product-description-container">
        <h2>Trama:</h2>
        <p><%= videogioco.getDescrizione() %></p>
      </div>

      <div class="price-and-actions-wrapper">
        <p class="price-text">€ <%= videogioco.getPrezzo() %></p>
        <div class="product-actions-container">
          <a href="aggiungiAlCarrello?id=<%= videogioco.getId() %>" class="add-to-cart-button">
            <img src="images/aggiungi_al_carrello.png" alt="Aggiungi al Carrello" />
          </a>
          <a href="aggiungiAllaWishlist?id=<%= videogioco.getId() %>" class="add-to-wishlist-button">
            <img src="images/aggiungi_alla_whishlist.png" alt="Aggiungi alla Wishlist" />
          </a>
        </div>
      </div>
    </div>
  </div>
</div>
<%
  }
%>

<%-- INIZIO BLOCCO CHATBOT AGGIUNTO --%>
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

<script src="js/rating.js"></script>
<script src="js/searchBar.js"></script>
<script src="js/chat.js"></script>
</body>
</html>