<%@ page import="model.CarrelloItem" %>
<%@ page import="java.util.List" %>
<%@ page import="model.CarrelloItemDAO" %>
<%@ page import="model.Customer" %>

<%
  Customer utente = (Customer) session.getAttribute("utente");
  if (utente != null && session.getAttribute("carrello") == null) {
    CarrelloItemDAO dao = new CarrelloItemDAO();
    List<CarrelloItem> carrello = dao.getCarrelloPerCliente(utente.getIdCliente());
    session.setAttribute("carrello", carrello);
  }
%>

<%--
  Created by IntelliJ IDEA.
  User: Giovinetti
  Date: 20/07/2025
  Time: 12:45
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Pagamento - Game & Fun</title>
  <link rel="stylesheet" href="css/payment.css">
  <link rel="stylesheet" href="css/carrello.css">
</head>
<body>

<div class="header-main-nav">
  <div class="nav-bar">
    <a href="<%= request.getContextPath() %>/index.jsp" title="Torna alla home">
      <img src="images/logo.png" alt="GAME & FUN Logo" class="logo">
    </a>
  </div>

  <div class="payment-progress-bar-container">
    <div class="payment-progress-bar">
      <div class="step"><span class="number">1</span> Carrello</div>
      <div class="line active"></div> <%-- Questa linea è attiva perché si passa dal carrello --%>
      <div class="step active"><span class="number">2</span> Pagamento</div>
      <div class="line"></div>
      <div class="step">
        <span class="icon"><i class="fas fa-lock"></i></span> Pagamento sicuro
      </div>
    </div>
  </div>
  <div class="nav-bar-spacer"></div>
</div>

<div class="payment-page-container">
  <div class="payment-form-section">
    <h2>Dettagli di pagamento</h2>
    <form action="checkout" method="post">
      <div class="form-group">
        <label for="card-number">Numero carta</label>
        <input type="text" id="card-number" name="cardNumber" placeholder="•••• •••• •••• ••••" required>
      </div>
      <div class="form-group">
        <label for="card-name">Nome sulla carta</label>
        <input type="text" id="card-name" name="cardName" placeholder="Nome Cognome" required>
      </div>
      <div class="form-row">
        <div class="form-group expiration-date">
          <label for="exp-month">Data di scadenza</label>
          <div class="exp-inputs">
            <input type="text" id="exp-month" name="expMonth" placeholder="MM" maxlength="2" required>
            <span>/</span>
            <input type="text" id="exp-year" name="expYear" placeholder="YY" maxlength="2" required>
          </div>
        </div>
        <div class="form-group cvv">
          <label for="cvv">CVV</label>
          <input type="text" id="cvv" name="cvv" placeholder="•••" maxlength="3" required>
        </div>
      </div>
      <button type="submit" class="pay-now-button" style="
                background-color: #9966cc;
                color: white;
                padding: 12px 24px;
                font-size: 16px;
                border: none;
                border-radius: 8px;
                cursor: pointer;
                transition: background-color 0.3s ease;">Paga ora</button>
    </form>
  </div>

  <div class="order-summary-section">
    <h2>Riepilogo ordine</h2>
      <%
      List<CarrelloItem> carrello = (List<CarrelloItem>) session.getAttribute("carrello");
      double totale = 0;
      if (carrello != null) {
        for (CarrelloItem item : carrello) {
          double subtot = item.getPrezzo() * item.getQuantita();
          totale += subtot;
    %>
    <div class="summary-item">
      <span><%= item.getTitolo() %> (Quantità: <%= item.getQuantita() %>)</span>
      <span class="price"><%= String.format("€ %.2f", subtot) %></span>
    </div>
      <%
        }
      }
    %>

    <div class="summary-divider"></div>
    <div class="summary-row">
      <span>Totale articoli:</span>
      <span class="value"><%= String.format("€ %.2f", totale) %></span>
    </div>
    <div class="summary-row">
      <span>Spedizione:</span>
      <span class="value">Gratuita</span>
    </div>
    <div class="summary-divider"></div>
    <div class="summary-row total-row">
      <span>Totale:</span>
      <span class="value"><%= String.format("€ %.2f", totale) %></span>
    </div>
  </div>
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