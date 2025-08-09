<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi Siamo - Game & Fun</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="css/mediaquerry.css">
    <link rel="stylesheet" href="css/footer.css">
    <link rel="stylesheet" href="css/chi_siamo.css">
</head>
<body>

<jsp:include page="header.jsp" />

<main class="chi-siamo-content">

    <section class="hero-section">
        <div class="hero-text">
            <h1><i class="fas fa-gamepad hero-icon"></i> La Nostra Storia: Passione e Divertimento Senza Limiti.</h1>
            <p>Benvenuti in Game & Fun, la vostra destinazione definitiva per i videogiochi.</p>
        </div>
    </section>

    <section class="about-us-intro section-dark">
        <div class="container">
            <h2>Chi Siamo Veramente?</h2>
            <div class="intro-text-only">
                <p>Game & Fun nasce dalla visione di un gruppo di appassionati che sognavano di creare un luogo dove l'amore per i videogiochi potesse esprimersi liberamente. Dal 2025, ci impegniamo a offrire un'esperienza unica, mettendo a disposizione dei nostri clienti non solo i titoli più recenti e iconici, ma anche un servizio impeccabile e una community che condivide la stessa passione.</p>
                <p>Crediamo che il videogioco sia più di un semplice passatempo: è una forma d'arte, un veicolo per storie incredibili e un potente strumento di connessione tra le persone. Per questo, ogni giorno lavoriamo per arricchire il nostro catalogo e migliorare la vostra esperienza sulla piattaforma, garantendo prodotti originali, spedizioni rapide e un supporto clienti sempre disponibile.</p>
            </div>
        </div>
    </section>

    <section class="values-section section-light">
        <div class="container">
            <h2>Cosa ci Rende Speciali</h2>
            <div class="values-grid">
                <div class="value-item">
                    <i class="fas fa-gamepad"></i>
                    <h3>Passione Autentica</h3>
                    <p>Siamo giocatori prima di tutto, e la nostra passione guida ogni scelta, dal catalogo al supporto.</p>
                </div>
                <div class="value-item">
                    <i class="fas fa-truck-fast"></i>
                    <h3>Spedizioni Rapide</h3>
                    <p>Sappiamo quanto sia importante ricevere i tuoi giochi in fretta. Processiamo e spediamo i tuoi ordini con la massima velocità.</p>
                </div>
                <div class="value-item">
                    <i class="fas fa-shield-alt"></i>
                    <h3>Acquisti Sicuri</h3>
                    <p>La tua sicurezza è la nostra priorità. Offriamo metodi di pagamento protetti e garantiamo la privacy dei tuoi dati.</p>
                </div>
                <div class="value-item">
                    <i class="fas fa-headset"></i>
                    <h3>Supporto Dedicato</h3>
                    <p>Il nostro team è sempre qui per te. Per qualsiasi domanda o problema, siamo pronti ad aiutarti.</p>
                </div>
            </div>
        </div>
    </section>

</main>

<%@ include file="footer.jsp" %>
<script src="js/searchBar.js"></script>

</body>
</html>