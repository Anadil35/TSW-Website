<%--
  Created by IntelliJ IDEA.
  User: Giovinetti
  Date: 16/07/2025
  Time: 00:20
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="it">
<head>
  <title>Termini e Condizioni - Game & Fun</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="stylesheet" href="css/home.css">
  <link rel="stylesheet" href="css/mediaquerry.css">
  <link rel="stylesheet" href="css/footer.css">
  <link rel="stylesheet" href="css/termini.css">
</head>
<body>

<jsp:include page="header.jsp" />

<main class="terms-content">
  <section class="terms-intro section-dark">
    <div class="container">
      <h1>Termini e Condizioni d'Uso di Game & Fun</h1>
      <p>Ultimo aggiornamento: 18 Luglio 2025</p>
      <p>Leggi attentamente i nostri termini e condizioni prima di effettuare un acquisto. Utilizzando il nostro sito, accetti le seguenti regole:</p>
    </div>
  </section>

  <section class="general-rules section-light">
    <div class="container">
      <h2>Regole Generali</h2>
      <ul>
        <li>Spedizioni garantite entro 24/48 ore lavorative.</li>
        <li>I resi sono accettati entro 14 giorni dalla ricezione.</li>
        <li>Accettiamo pagamenti sicuri con carta di credito, PayPal, e bonifico.</li>
      </ul>
    </div>
  </section>

  <section class="more-info section-dark">
    <div class="container">
      <h2>Informazioni Aggiuntive</h2>
      <p>Per una panoramica completa dei nostri servizi e delle politiche, si prega di consultare le sezioni dedicate del nostro sito. La tua soddisfazione è la nostra priorità.</p>
      <p>Ci riserviamo il diritto di aggiornare questi termini periodicamente. Qualsiasi modifica sarà pubblicata su questa pagina.</p>
    </div>
  </section>

  <section class="contact-terms section-light">
    <div class="container">
      <h2>Contattaci</h2>
      <p>Per qualsiasi domanda riguardante i nostri Termini e Condizioni, non esitare a contattarci a: <a href="mailto:info@gameandfun.com">info@gameandfun.com</a></p>
    </div>
  </section>
</main>

<%@ include file="footer.jsp" %>
<script src="js/searchBar.js"></script>

</body>
</html>
