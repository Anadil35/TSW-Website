<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard Admin - Game & Fun</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="css/admin-style.css">
</head>
<body>

<div class="admin-wrapper"> <%-- Contenitore generale per l'area admin --%>

    <header class="admin-header">
        <div class="admin-header-content container">
            <a href="admin-dashboard.jsp" title="Torna alla Dashboard Admin">
                <img src="images/logo.png" alt="Game & Fun Logo" class="logo">
            </a>
            <h1>Area Amministrativa</h1>
            <nav class="admin-nav">
                <a href="admin-dashboard.jsp" class="nav-item current-page">Dashboard</a> <%-- Link corrente --%>
                <a href="gestione-videogiochi" class="nav-item">Gestione Videogiochi</a>
                <a href="gestione-utenti" class="nav-item">Gestione Utenti</a>
                <a href="gestione-ordini" class="nav-item">Gestione Ordini</a>
                <form action="logout" method="get" class="logout-form">
                    <button type="submit" class="logout-button"><i class="fas fa-sign-out-alt"></i> Logout</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="admin-main-content">
        <div class="container welcome-dashboard"> <%-- Aggiunta classe per stili specifici della dashboard --%>
            <h2>Benvenuto, Admin!</h2>
            <p>Utilizza il menu di navigazione qui sopra per gestire il tuo negozio Game & Fun.</p>

            <div class="dashboard-links-grid">
                <a href="gestione-ordini" class="dashboard-card">
                    <i class="fas fa-receipt dashboard-icon"></i>
                    <h3>Gestione Ordini</h3>
                    <p>Visualizza e gestisci tutti gli ordini effettuati dai clienti.</p>
                </a>
                <a href="gestione-videogiochi" class="dashboard-card">
                    <i class="fas fa-gamepad dashboard-icon"></i>
                    <h3>Gestione Videogiochi</h3>
                    <p>Aggiungi, modifica ed elimina i videogiochi dal catalogo.</p>
                </a>
                <a href="gestione-utenti" class="dashboard-card">
                    <i class="fas fa-users dashboard-icon"></i>
                    <h3>Gestione Utenti</h3>
                    <p>Controlla e gestisci gli account degli utenti registrati.</p>
                </a>
                <%-- Puoi aggiungere altre card qui, se avrai altre sezioni admin (es. Statistiche, Promozioni) --%>
            </div>

        </div>
    </main>

</div> <%-- Chiusura admin-wrapper --%>

</body>
</html>