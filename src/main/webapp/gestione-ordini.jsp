<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, model.Ordine" %>
<%@ page import="java.text.DecimalFormat" %>
<%@ page import="java.net.URLEncoder" %> <%-- Importa per la codifica URL --%>

<%
    // Recupera la lista di oggetti Ordine dalla richiesta.
    // Ogni oggetto Ordine in questa lista rappresenta una singola riga di prodotto all'interno di un ordine.
    List<Ordine> ordini = (List<Ordine>) request.getAttribute("ordini");

    // Per formattare i valori monetari
    DecimalFormat df = new DecimalFormat("#0.00");

    // --- Logica di Raggruppamento Dati ---
    // Raggruppa gli elementi dell'ordine per ID Ordine effettivo per la visualizzazione.
    // Mappa: ID Ordine -> Lista di oggetti Ordine (dove ogni Ordine è una riga di prodotto)
    Map<Integer, List<Ordine>> ordiniGrouped = new LinkedHashMap<>(); // LinkedHashMap mantiene l'ordine di inserimento
    if (ordini != null) {
        for (Ordine o : ordini) {
            ordiniGrouped.computeIfAbsent(o.getIdOrdine(), k -> new ArrayList<>()).add(o);
        }
    }
    // --- Fine Logica di Raggruppamento Dati ---

    // Recupera i messaggi di successo o errore dal request scope (passati dal servlet GestioneOrdini)
    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");
%>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestione Ordini - Game & Fun Admin</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="css/admin-style.css"> <%-- Il tuo CSS admin --%>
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
        <div class="container">
            <%-- Blocco per visualizzare i messaggi di successo o errore --%>
            <% if (successMessage != null && !successMessage.isEmpty()) { %>
            <div class="message success-message">
                <i class="fas fa-check-circle"></i> <%= successMessage %>
            </div>
            <% } %>
            <% if (errorMessage != null && !errorMessage.isEmpty()) { %>
            <div class="message error-message">
                <i class="fas fa-exclamation-triangle"></i> <%= errorMessage %>
            </div>
            <% } %>

            <h2>Ordini Effettuati</h2>

            <%
                if (ordiniGrouped.isEmpty()) {
            %>
            <p class="no-data-message">Nessun ordine trovato.</p>
            <%
            } else {
                // Itera attraverso gli ordini raggruppati (ogni entry è un ordine completo)
                for (Map.Entry<Integer, List<Ordine>> entry : ordiniGrouped.entrySet()) {
                    Integer currentOrderId = entry.getKey();
                    List<Ordine> orderItems = entry.getValue(); // Queste sono le singole righe/prodotti per questo ordine

                    // Puoi recuperare altri dettagli dell'ordine qui dal primo elemento,
                    // assumendo che dettagli come idCliente, dataOrdine, indirizzo, ecc. siano gli stessi per tutte le righe di un dato ordine
                    Ordine firstItemOfOrder = orderItems.get(0);
            %>
            <div class="order-group-card"> <%-- Nuova card per raggruppare i prodotti di un singolo ordine --%>
                <div class="order-group-header">
                    <h3>Ordine ID: <%= currentOrderId %></h3>
                    <p>Cliente ID: <strong><%= firstItemOfOrder.getIdCliente() %></strong></p>
                    <%-- Aggiungi qui altri dettagli dell'ordine se disponibili nel primo elemento, es:
                    <p>Data Ordine: <%= firstItemOfOrder.getDataOrdine() %></p>
                    <p>Indirizzo: <%= firstItemOfOrder.getIndirizzoSpedizione() %></p>
                    --%>
                </div>

                <div class="table-responsive">
                    <table class="admin-table order-items-table"> <%-- Classe specifica per la tabella dei prodotti nell'ordine --%>
                        <thead>
                        <tr>
                            <th>Titolo Prodotto</th>
                            <th>Chiave Gioco</th>
                            <th>Quantità</th>
                            <th>Prezzo Un.</th>
                            <th>Subtotale</th>
                            <th>Azioni</th>
                        </tr>
                        </thead>
                        <tbody>
                        <%
                            double orderTotal = 0.0;
                            for (Ordine item : orderItems) {
                                // Assumiamo che getPrezzo() ritorni il prezzo unitario del prodotto per quella riga
                                double itemSubtotal = item.getQuantita() * item.getPrezzo();
                                orderTotal += itemSubtotal;
                        %>
                        <tr>
                            <td data-label="Titolo Prodotto"><%= item.getTitolo() %></td>
                            <td data-label="Chiave Gioco"><%= item.getChiaveGioco() %></td>
                            <td data-label="Quantità"><%= item.getQuantita() %></td>
                            <td data-label="Prezzo Un.">€ <%= df.format(item.getPrezzo()) %></td>
                            <td data-label="Subtotale">€ <%= df.format(itemSubtotal) %></td>
                            <td data-label="Azioni" class="table-actions">
                                <%-- AGGIORNATO: Passa TUTTI e 4 gli identificatori della riga per Modifica --%>
                                <a href="ModificaOrdine?idOrdine=<%= item.getIdOrdine() %>&idCliente=<%= item.getIdCliente() %>&titolo=<%= URLEncoder.encode(item.getTitolo(), "UTF-8") %>&chiaveGioco=<%= URLEncoder.encode(item.getChiaveGioco(), "UTF-8") %>"
                                   class="action-button edit-button"><i class="fas fa-edit"></i> Modifica</a>

                                <%-- AGGIORNATO: Passa TUTTI e 4 gli identificatori della riga per Elimina --%>
                                <a href="EliminaOrdine?idOrdine=<%= item.getIdOrdine() %>&idCliente=<%= item.getIdCliente() %>&titolo=<%= URLEncoder.encode(item.getTitolo(), "UTF-8") %>&chiaveGioco=<%= URLEncoder.encode(item.getChiaveGioco(), "UTF-8") %>"
                                   class="action-button delete-button"
                                   onclick="return confirm('Sei sicuro di voler eliminare questo prodotto dall\'ordine?');"><i class="fas fa-trash-alt"></i> Elimina</a>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                        </tbody>
                        <tfoot>
                        <tr>
                            <td colspan="4" class="text-right"><strong>Totale Ordine:</strong></td>
                            <td colspan="2"><strong>€ <%= df.format(orderTotal) %></strong></td>
                        </tr>
                        </tfoot>
                    </table>
                </div>
            </div>
            <%
                    } // Fine del ciclo for (Map.Entry...)
                } // Fine dell'if-else per ordiniGrouped.isEmpty()
            %>
        </div>
    </main>
</div>

</body>
</html>