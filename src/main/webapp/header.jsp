<%--
  Created by IntelliJ IDEA.
  User: Giovinetti
  Date: 15/07/2025
  Time: 23:39
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Recupera l'utente dalla sessione
    model.Customer utente = (model.Customer) session.getAttribute("utente");
    // Recupera lo stato di isAdmin dalla sessione
    Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
%>
<%-- Inclusione dei CSS specifici per l'header (se ne hai uno a parte) --%>
<link rel="stylesheet" href="css/header.css">
<%-- Inclusione dei CSS per la barra di ricerca, i risultati e l'icona (importante che sia dopo header.css se ci sono override) --%>
<link rel="stylesheet" href="css/search.css">


<div class="header-bar">
    <div class="left-content">
        <span>
          <img src="images/telefono.png" alt="Telefono" class="header-icon"> +39 0818425533
        </span>
        <span>|</span>
        <span>
          <img src="images/email.png" alt="Email" class="header-icon"> info@gameandfun.com
        </span>
        <span>|</span>
        <span>
          <img src="images/whatsapp.png" alt="WhatsApp" class="header-icon"> Whatsapp: +39 332343555
        </span>
    </div>

    <div class="spedizione-pagamenti">
        <img src="images/furgoncino.png" alt="Spedizione" class="header-icon"> Spedizioni in 24/48h
        <span>|</span>
        <img src="images/carta.png" alt="Pagamenti" class="header-icon"> Pagamenti sicuri
    </div>
</div>

<div class="nav-bar">
    <a href="index.jsp" title="Torna alla home">
        <img src="images/logo.png" alt="GAME & FUN Logo" class="logo">
    </a>

    <div class="main-nav-content">
        <div class="search-and-platforms-container">
            <div class="search-container">
                <input type="text" id="searchBar" class="search-bar" placeholder="Cerca videogiochi..." autocomplete="off" />
                <i class="fas fa-search search-icon"></i> <%-- Icona della lente di ingrandimento --%>
                <div id="results"></div> <%-- Contenitore dei risultati della ricerca --%>
            </div>

            <div class="platform-and-user-icons">
                <div class="platform-links">
                    <img src="images/preorder.png" alt="Preorder">
                    <img src="images/ps5_logo.png" alt="PS5">
                    <img src="images/nintendo_logo.png" alt="Nintendo">
                    <img src="images/xbox_logo.png" alt="Xbox">
                    <img src="images/digital_key.png" alt="Digital Key">
                </div>

                <div class="user-icons-container">
                    <a href="WishlistServlet" class="wishlist-logo-button" title="Vai alla mia wishlist">
                        <img src="images/whishhearth.png" alt="Wishlist" class="wishlist-logo" width="35" height="35">
                    </a>
                    <a href="carrello.jsp" class="cart-logo-button" title="Vai al carrello">
                        <img src="images/carrello.png" alt="Carrello" class="cart-logo" width="35" height="35">
                    </a>
                    <% if (utente != null) { %>
                    <a href="${pageContext.request.contextPath}/gestione-utenti" class="user-profile-link" title="Il mio account">
                        <img src="images/user_logo.png" alt="Profilo Utente" class="user-logo">
                        <span class="user-name"><%= utente.getNome() %></span> <%-- QUI VISUALIZZIAMO IL NOME --%>
                    </a>
                    <a href="${pageContext.request.contextPath}/logout" class="logout-link" title="Esci"> <%-- Modifica qui --%>
                        <i class="fas fa-sign-out-alt"></i>
                    </a>
                    <% } else { %>
                    <a href="login.jsp" class="user-logo-button" title="Login / Registrazione">
                        <img src="images/user_logo.png" alt="Login" class="user-logo">
                    </a>
                    <% } %>
                </div>
            </div>
        </div>
    </div>
</div>