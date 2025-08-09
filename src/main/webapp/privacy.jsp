<%--
  Created by IntelliJ IDEA.
  User: Giovinetti
  Date: 16/07/2025
  Time: 00:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="it">
<head>
    <title>Privacy Policy - Game & Fun</title>
    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="css/mediaquerry.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/privacy.css">
</head>
<body>

<jsp:include page="header.jsp" />

<main class="privacy-content">
    <section class="privacy-intro section-dark">
        <div class="container">
            <h1>Privacy Policy di Game & Fun</h1>
            <p>Ultimo aggiornamento: 18 Luglio 2025</p>
            <p>La presente Privacy Policy descrive come Game & Fun ("noi", "nostro" o "il Titolare") raccoglie, utilizza e divulga le tue informazioni personali quando visiti il nostro sito web e utilizzi i nostri servizi. La tua privacy è di fondamentale importanza per noi.</p>
        </div>
    </section>

    <section class="data-collection section-light">
        <div class="container">
            <h2>1. Quali dati raccogliamo?</h2>
            <h3>Dati che ci Fornisci Volontariamente:</h3>
            <ul>
                <li><strong>Informazioni di Contatto:</strong> Nome, indirizzo email, indirizzo postale (quando ti registri, effettui un ordine o ci contatti).</li>
                <li><strong>Dati di Credenziali:</strong> Nome utente e password (per il tuo account).</li>
                <li><strong>Dati di Transazione:</strong> Informazioni relative ai tuoi acquisti.</li>
                <li><strong>Comunicazioni:</strong> Contenuto dei messaggi che ci invii (es. supporto clienti, feedback).</li>
            </ul>
            <h3>Dati Raccolti Automaticamente:</h3>
            <ul>
                <li><strong>Dati di Utilizzo:</strong> Informazioni su come accedi e utilizzi il nostro sito (es. pagine visitate, tempo di permanenza).</li>
                <li><strong>Dati del Dispositivo:</strong> Indirizzo IP, tipo di browser, sistema operativo.</li>
            </ul>
        </div>
    </section>

    <section class="how-we-use section-dark">
        <div class="container">
            <h2>2. Come utilizziamo i tuoi dati?</h2>
            <p>Utilizziamo le informazioni raccolte per:</p>
            <ul>
                <li>Fornire e gestire i nostri servizi (elaborare ordini, gestire account).</li>
                <li>Migliorare il nostro sito e personalizzare la tua esperienza.</li>
                <li>Inviarti comunicazioni di marketing (con il tuo consenso).</li>
                <li>Garantire la sicurezza del sito e prevenire frodi.</li>
                <li>Adempiere a obblighi legali.</li>
            </ul>
        </div>
    </section>

    <section class="your-rights section-light">
        <div class="container">
            <h2>3. I tuoi diritti</h2>
            <p>Hai il diritto di accedere, rettificare, cancellare i tuoi dati personali, opporti al loro trattamento e richiedere la portabilità. Per esercitare questi diritti, contattaci.</p>
            <p>Puoi richiedere in qualsiasi momento la cancellazione del tuo profilo e dei tuoi dati personali.</p>
        </div>
    </section>

    <section class="contact-us section-dark">
        <div class="container">
            <h2>4. Contattaci</h2>
            <p>Per qualsiasi domanda sulla nostra Privacy Policy, puoi contattarci a: <a href="mailto:info@gameandfun.com">info@gameandfun.com</a></p>
        </div>
    </section>
</main>

<%@ include file="footer.jsp" %>
<script src="js/searchBar.js"></script>

</body>
</html>

