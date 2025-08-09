<%--
  Created by IntelliJ IDEA.
  User: Giovinetti
  Date: 16/07/2025
  Time: 12:30
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Customer" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Modifica Ordine - Game & Fun Admin</title>
    <link rel="stylesheet" type="text/css" href="css/admin-style.css" />
</head>
<body>
<main class="admin-main-content">
    <div class="container">
        <h2>Modifica Utente</h2> <%-- Usato h2 e centrato --%>

        <%
            Customer utente = (Customer) request.getAttribute("utente");
            if (utente == null) {
        %>
        <p class="no-data-message">Utente non trovato.</p> <%-- Aggiunta classe per stile messaggio --%>
        <%
        } else {
        %>
        <div class="form-section"> <%-- Classe per raggruppare e stilizzare il form --%>
            <form action="gestione-utenti" method="post" class="admin-form"> <%-- Classe per stile form --%>
                <input type="hidden" name="action" value="updateUser" />
                <input type="hidden" name="id_cliente" value="<%= utente.getIdCliente() %>" />

                <div class="form-group"> <%-- Gruppi per label e input --%>
                    <label for="nome">Nome:</label>
                    <input type="text" id="nome" name="nome" value="<%= utente.getNome() %>" required />
                </div>

                <div class="form-group">
                    <label for="cognome">Cognome:</label>
                    <input type="text" id="cognome" name="cognome" value="<%= utente.getCognome() %>" required />
                </div>

                <div class="form-group">
                    <label for="indirizzo">Indirizzo:</label>
                    <input type="text" id="indirizzo" name="indirizzo" value="<%= utente.getIndirizzo() %>" required />
                </div>

                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="<%= utente.getEmail() %>" required />
                </div>

                <div class="form-group">
                    <label for="password">Password (lascia vuoto per non modificare):</label>
                    <input type="password" id="password" name="password" />
                </div>

                <button type="submit" class="btn submit-btn">Aggiorna Utente</button> <%-- Classe per stile bottone --%>
            </form>
        </div>

        <p style="text-align: center; margin-top: 20px;">
            <a href="gestione-utenti" class="action-button edit-button">Torna alla lista dei clienti</a> <%-- Usato stile action-button --%>
        </p>

        <%
            }
        %>
    </div>
</main>

</body>
</html>

