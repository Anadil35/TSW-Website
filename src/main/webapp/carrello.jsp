<%@ page import="model.CarrelloItem" %>
<%@ page import="java.util.List" %>
<%@ page import="model.VideogameDAO" %>
<%@ page import="model.Videogame" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Il mio Carrello - Game & Fun</title>
    <link rel="stylesheet" href="css/carrello.css">
    <style>
        .cart-item {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }
        .item-details-left {
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        .item-details-right {
            display: flex;
            flex-direction: column;
            justify-content: center;
            gap: 10px;
        }
        .remove-item-btn {
            margin-top: 10px;
        }
        .item-details-right h3 {
            font-size: 24px; /* Aumentata la grandezza del titolo */
            margin: 0;
        }
        /* Animazione zoom logo */
        .logo {
            transition: transform 0.3s ease;
        }
        .logo:hover {
            transform: scale(1.1);
            cursor: pointer;
        }
    </style>
</head>
<body>

<div class="header-main-nav">
    <div class="nav-bar">
        <a href="<%= request.getContextPath() %>/index.jsp" title="Torna alla home">
            <img src="images/logo.png" alt="GAME & FUN Logo" class="logo">
        </a>
    </div>

    <div class="payment-progress-bar header-progress">
        <div class="step active"><span class="number">1</span> Carrello</div>
        <div class="line"></div>
        <div class="step"><span class="number">2</span> Pagamento</div>
        <div class="line"></div>
        <div class="step">
            <span class="icon"><i class="fas fa-lock"></i></span> Pagamento sicuro <br>
            <span class="small-text">256-bit SSL Secured</span>
        </div>
    </div>
    <div class="nav-bar-spacer"></div>
</div>

<div class="cart-page-container">
    <div class="cart-items-section">
        <h2>Carrello</h2>
        <%@ page import="model.CarrelloItemDAO" %>
        <%
            Integer idCliente = (Integer) session.getAttribute("id_cliente");
            List<CarrelloItem> carrello = null;
            double totaleArticoli = 0.0;

            if (idCliente != null) {
                CarrelloItemDAO carrelloDAO = new CarrelloItemDAO();
                carrello = carrelloDAO.getCarrelloPerCliente(idCliente);
            } else {
                carrello = (List<CarrelloItem>) session.getAttribute("carrello");
            }

            if (carrello != null && !carrello.isEmpty()) {
                for (CarrelloItem item : carrello) {
                    double prezzoTotaleGioco = item.getPrezzo() * item.getQuantita();
                    totaleArticoli += prezzoTotaleGioco;
        %>
        <div class="cart-item">
            <div class="item-details-left">
                <img src="<%= item.getCopertina() %>" alt="Copertina di <%= item.getTitolo() %>" style="width: 150px; border-radius: 10px; margin-bottom: 10px;">
                <form action="<%= request.getContextPath() %>/rimuoviDalCarrello" method="post">
                    <input type="hidden" name="titolo" value="<%= item.getTitolo() %>">
                    <input type="hidden" name="chiave" value="<%= item.getChiaveGioco() %>">
                    <button type="submit" class="remove-item-btn">Rimuovi</button>
                </form>
            </div>
            <div class="item-details-right">
                <h3><%= item.getTitolo() %></h3>
                <p>Quantità: <%= item.getQuantita() %></p>
            </div>
        </div>
        <%
            }
        } else {
        %>
        <p>Il carrello è vuoto.</p>
        <%
            }
        %>
    </div>

    <div class="cart-summary-section">
        <h2>Riepilogo</h2>
        <div class="summary-row">
            <span>Prezzo articoli:</span>
            <span class="value">€ <%= String.format("%.2f", totaleArticoli) %></span>
        </div>
        <div class="summary-row">
            <span>Spedizione:</span>
            <span class="value">Gratuita</span>
        </div>
        <div class="summary-divider"></div>
        <div class="summary-row total-row">
            <span>Totale:</span>
            <span class="value">€ <%= String.format("%.2f", totaleArticoli) %></span>
        </div>
    </div>
    <%
        if (carrello != null && !carrello.isEmpty()) {
    %>
    <form action="payment.jsp" method="get">
        <button type="submit" class="checkout-button" style="        background-color: #9966cc;
        color: white;        padding: 12px 24px;
        font-size: 16px;        border: none;
        border-radius: 8px;        cursor: pointer;
        transition: background-color 0.3s ease;">Procedi al pagamento</button></form>
    <%
        }
    %>
</div>

<footer class="site-footer">
    <div class="footer-content">
        <div class="footer-left">
            <span class="footer-rating">Eccellente <span class="stars">&#9733;&#9733;&#9733;&#9733;&#9733;</span></span>
        </div>
        <div class="footer-center">
            <p>Pagamenti accettati</p>
            <img src="images/visa.png" alt="Visa">
            <img src="images/mastercard.png" alt="Mastercard">
            <img src="images/american.png" alt="American Express">
            <img src="images/sepa.png" alt="SEPA">
        </div>
        <div class="footer-right">
            <span class="location"><i class="fas fa-map-marker-alt"></i> Italia</span>
            <span class="language"><i class="fas fa-globe"></i> Italiano</span>
            <span class="currency"><i class="fas fa-euro-sign"></i> EUR</span>
        </div>
    </div>
</footer>

</body>
</html>
