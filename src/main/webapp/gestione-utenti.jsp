<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Customer" %>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestione Utenti - Game & Fun Admin</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <link rel="stylesheet" type="text/css" href="css/admin-style.css">
    <%-- Se hai un CSS specifico per i form che non è già in admin-style.css, includilo qui --%>
    <%-- <link rel="stylesheet" type="text/css" href="css/admin-forms.css"> --%>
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
                <a href="gestione-utenti" class="nav-item current-page">Gestione Utenti</a> <%-- Link corrente --%>
                <a href="gestione-ordini" class="nav-item">Gestione Ordini</a>
                <form action="logout" method="get" class="logout-form">
                    <button type="submit" class="logout-button"><i class="fas fa-sign-out-alt"></i> Logout</button>
                </form>
            </nav>
        </div>
    </header>

    <main class="admin-main-content">
        <div class="container">
            <h2>Gestione Utenti Registrati</h2>

            <p class="section-description">Qui puoi visualizzare, modificare, eliminare e aggiungere nuovi utenti al sistema.</p>

            <%
                List<Customer> utenti = (List<Customer>) request.getAttribute("utenti");
                if (utenti == null || utenti.isEmpty()) {
            %>
            <p class="no-data-message">Nessun utente presente nel sistema.</p>
            <%
            } else {
            %>
            <div class="table-responsive">
                <table class="admin-table">
                    <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nome</th>
                        <th>Cognome</th>
                        <th>Indirizzo</th>
                        <th>Email</th>
                        <th>Password (Hash)</th>
                        <th>Azioni</th>
                    </tr>
                    </thead>
                    <tbody>
                    <%
                        for (Customer c : utenti) {
                    %>
                    <tr>
                        <td><%= c.getIdCliente() %></td>
                        <td><%= c.getNome() %></td>
                        <td><%= c.getCognome() %></td>
                        <td><%= c.getIndirizzo() %></td>
                        <td><%= c.getEmail() %></td>
                        <td><%= c.getPassword() %></td> <%-- mostra hash --%>
                        <td class="table-actions">
                            <form action="gestione-utenti" method="get" class="action-form">
                                <input type="hidden" name="action" value="editUser" />
                                <input type="hidden" name="id_cliente" value="<%= c.getIdCliente() %>" />
                                <button type="submit" class="action-button edit-button"><i class="fas fa-edit"></i> Modifica</button>
                            </form>
                            <form action="gestione-utenti" method="get" class="action-form" onsubmit="return confirm('Sei sicuro di voler eliminare questo utente?');">
                                <input type="hidden" name="action" value="deleteUser" />
                                <input type="hidden" name="id_cliente" value="<%= c.getIdCliente() %>" />
                                <button type="submit" class="action-button delete-button"><i class="fas fa-trash-alt"></i> Elimina</button>
                            </form>
                        </td>
                    </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
            <%
                }
            %>

            <hr class="section-divider" />

            <h2>Aggiungi Nuovo Utente</h2>
            <div class="form-section"> <%-- Contenitore per il form --%>
                <form action="gestione-utenti" method="post" class="admin-form">
                    <input type="hidden" name="action" value="addUser" />

                    <div class="form-group">
                        <label for="nome">Nome:</label>
                        <input type="text" id="nome" name="nome" required />
                    </div>

                    <div class="form-group">
                        <label for="cognome">Cognome:</label>
                        <input type="text" id="cognome" name="cognome" required />
                    </div>

                    <div class="form-group">
                        <label for="indirizzo">Indirizzo:</label>
                        <input type="text" id="indirizzo" name="indirizzo" required />
                    </div>

                    <div class="form-group">
                        <label for="email">Email:</label>
                        <input type="email" id="email" name="email" required />
                    </div>

                    <div class="form-group">
                        <label for="password">Password:</label>
                        <input type="password" id="password" name="password" required />
                    </div>

                    <button type="submit" class="btn submit-btn"><i class="fas fa-plus-circle"></i> Aggiungi Utente</button>
                </form>
            </div>
        </div>
    </main>

</div> <%-- Chiusura admin-wrapper --%>

</body>
</html>