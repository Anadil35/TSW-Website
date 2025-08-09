<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Ordine" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.net.URLEncoder" %> <%-- Importa per la codifica URL --%>

<%
    // Recupera la singola riga d'ordine dal request scope
    // Questo oggetto 'rigaOrdine' viene passato dal ModificaOrdineRiga servlet nel suo doGet
    Ordine rigaOrdine = (Ordine) request.getAttribute("rigaOrdine");
    DecimalFormat df = new DecimalFormat("#0.00");

    // Reindirizza se la riga dell'ordine non è stata trovata (gestito anche nel servlet, ma è buona prassi)
    if (rigaOrdine == null) {
        response.sendRedirect(request.getContextPath() + "/gestione-ordini");
        return;
    }
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifica Riga Ordine - Admin - Game & Fun</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="css/admin-style.css"> <%-- Assicurati che il percorso sia corretto --%>
</head>
<body>

<div class="admin-wrapper">

    <header class="admin-header">
        <div class="admin-header-content container">
            <a href="admin-dashboard.jsp" title="Torna alla Dashboard Admin">
                <img src="images/logo.png" alt="Game & Fun Logo" class="logo">
            </a>
            <h1>Area Amministrativa</h1>
            <nav class="admin-nav">
                <a href="admin-dashboard.jsp" class="nav-item">Dashboard</a>
                <a href="gestione-videogiochi" class="nav-item">Gestione Videogiochi</a>
                <a href="gestione-utenti" class="nav-item">Gestione Utenti</a>
                <a href="gestione-ordini" class="nav-item current-page">Gestione Ordini</a>
                <form action="logout" method="get" class="logout-form">
                    <button type="submit" class="logout-button"><i class="fas fa-sign-out-alt"></i> Logout</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="admin-main-content">
        <div class="container form-container">
            <h2>Modifica Riga Ordine #<%= rigaOrdine.getIdOrdine() %> - Prodotto: <%= rigaOrdine.getTitolo() %></h2>

            <%-- Il form invierà i dati al doPost del servlet ModificaOrdineRiga --%>
            <form action="ModificaOrdine" method="post" class="admin-form">
                <%--
                    Questi campi hidden sono FONDAMENTALI.
                    Contengono gli identificatori ORIGINALI della riga d'ordine.
                    Vengono usati nel doPost del servlet ModificaOrdine
                    e nel metodo updateOrdine del DAO per trovare e aggiornare
                    la riga corretta nel database.
                    Sono codificati per URL per gestire caratteri speciali.
                --%>
                <input type="hidden" name="idOrdine" value="<%= rigaOrdine.getIdOrdine() %>">
                <input type="hidden" name="oldIdCliente" value="<%= rigaOrdine.getIdCliente() %>">
                <input type="hidden" name="oldTitolo" value="<%= URLEncoder.encode(rigaOrdine.getTitolo(), "UTF-8") %>">
                <input type="hidden" name="oldChiaveGioco" value="<%= URLEncoder.encode(rigaOrdine.getChiaveGioco(), "UTF-8") %>">

                <div class="form-group">
                    <label for="idCliente">ID Cliente:</label>
                    <%-- idCliente è solitamente non modificabile per una riga d'ordine --%>
                    <input type="text" id="idCliente" name="idCliente" value="<%= rigaOrdine.getIdCliente() %>" readonly>
                </div>

                <div class="form-group">
                    <label for="titolo">Titolo Prodotto:</label>
                    <input type="text" id="titolo" name="titolo" value="<%= rigaOrdine.getTitolo() %>" required>
                </div>

                <div class="form-group">
                    <label for="chiaveGioco">Chiave Gioco:</label>
                    <input type="text" id="chiaveGioco" name="chiaveGioco" value="<%= rigaOrdine.getChiaveGioco() %>">
                </div>

                <div class="form-group">
                    <label for="quantita">Quantità:</label>
                    <input type="number" id="quantita" name="quantita" value="<%= rigaOrdine.getQuantita() %>" min="1" required>
                </div>

                <div class="form-group">
                    <label for="prezzo">Prezzo Unitario:</label>
                    <%-- Usiamo replace(",", ".") per garantire il formato decimale corretto per input type="number" --%>
                    <input type="number" id="prezzo" name="prezzo" value="<%= df.format(rigaOrdine.getPrezzo()).replace(",", ".") %>" step="0.01" min="0.01" required>
                </div>

                <div class="form-actions">
                    <button type="submit" class="action-button edit-button"><i class="fas fa-save"></i> Salva Modifiche</button>
                    <a href="gestione-ordini" class="action-button delete-button"><i class="fas fa-times"></i> Annulla</a>
                </div>
            </form>
        </div>
    </main>
</div>

</body>
</html>