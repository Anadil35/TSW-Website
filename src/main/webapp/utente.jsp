<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="model.Customer" %>
<%@ page import="model.Ordine" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.DecimalFormat" %> <%-- Import per formattare il prezzo --%>

<%
  // Recupera l'oggetto Customer dalla sessione
  Customer cliente = (Customer) session.getAttribute("utente");

  // Se l'utente non è loggato, reindirizza alla pagina di login
  if (cliente == null) {
    response.sendRedirect(request.getContextPath() + "/login.jsp");
    return;
  }

  // Se l'utente è un admin, potresti voler reindirizzarlo alla dashboard admin
  // (questo dipende dalla tua logica: se un admin può anche accedere alla sua area utente, lascia così)
  // if (cliente.isAdmin()) {
  //   response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");
  //   return;
  // }

  // Inizializza DecimalFormat per i prezzi
  DecimalFormat df = new DecimalFormat("#0.00");
%>
<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <%-- Assicurati che il titolo sia corretto per la tua pagina utente --%>
  <title>Area Utente - <%= cliente.getNome() %> <%= cliente.getCognome() %> - Game & Fun</title>
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
  <link rel="stylesheet" href="css/user.css">
  <link rel="stylesheet" href="css/footer.css">

  <%-- Se non hai main-style.css, Rimuovi o commenta questa riga --%>
  <%-- <link rel="stylesheet" href="css/main-style.css"> --%>
</head>
<body>

<div class="user-dashboard-wrapper">
  <header class="user-header">
    <div class="user-header-content container">
      <a href="index.jsp" title="Torna alla Home">
        <img src="images/logo.png" alt="Game & Fun Logo" class="logo"> <%-- Assicurati che il percorso del logo sia corretto --%>
      </a>
      <h1>Ciao, <%= cliente.getNome() %>!</h1>
      <nav class="user-nav">
        <a href="<%= request.getContextPath() %>/gestione-utenti" class="nav-item current-page">Profilo</a> <%-- Link a se stessa, con il nome corretto --%>
        <a href="<%= request.getContextPath() %>/WishlistServlet" class="nav-item">Preferiti</a>
        <a href="<%= request.getContextPath() %>/carrello.jsp" class="nav-item">Carrello</a>
        <form action="<%= request.getContextPath() %>/logout" method="get" class="logout-form">
          <button type="submit" class="logout-button"><i class="fas fa-sign-out-alt"></i> Logout</button>
        </form>
      </nav>
    </div>
  </header>

  <main class="user-main-content">
    <div class="container">
      <h2>Il Mio Profilo</h2>
      <p class="section-description">Qui puoi visualizzare e aggiornare i tuoi dati personali.</p>

      <%-- Messaggio di successo per l'aggiornamento dei dati --%>
      <% if("true".equals(request.getParameter("modificaSuccesso"))){%>
      <div class="success-message">
        <i class="fas fa-check-circle"></i> I tuoi dati sono stati aggiornati con successo!
      </div>
      <% } %>

      <div class="form-section">
        <%-- Il form per l'aggiornamento dei dati utente --%>
        <%-- Assicurati che il tuo Servlet di update sia mappato correttamente, es. a "/updateProfile" --%>
        <form action="<%= request.getContextPath() %>/gestione-utenti" method="post" class="user-profile-form">
          <input type="hidden" name="action" value="updateUser">
          <input type="hidden" name="id_cliente" value="<%= cliente.getIdCliente() %>">

          <div class="form-group">
            <label for="nome">Nome:</label>
            <input type="text" id="nome" name="nome" value="<%= cliente.getNome() %>" required>
          </div>

          <div class="form-group">
            <label for="cognome">Cognome:</label>
            <input type="text" id="cognome" name="cognome" value="<%= cliente.getCognome() %>" required>
          </div>

          <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= cliente.getEmail() %>" required>
          </div>

          <div class="form-group">
            <label for="indirizzo">Indirizzo:</label>
            <input type="text" id="indirizzo" name="indirizzo" value="<%= cliente.getIndirizzo() %>" required>
          </div>

          <div class="form-group">
            <label for="password">Nuova Password:</label>
            <input type="password" id="password" name="password" placeholder="Lascia vuoto per non cambiare">
            <p class="form-note">Lascia vuoto se non vuoi cambiare la password.</p>
          </div>

          <button type="submit" class="btn primary-btn"><i class="fas fa-save"></i> Salva Modifiche</button>
        </form>
      </div>

      <hr class="section-divider" />

      <% List<Ordine> ordini = (List<Ordine>) request.getAttribute("ordiniUtente");
        if (ordini != null && !ordini.isEmpty()) {
      %>
      <section class="ordini-section">
        <h2>I miei ordini</h2>
        <table class="orders-table"> <%-- Applicata la classe CSS 'orders-table' --%>
          <thead>
          <tr>
            <th>ID Ordine</th>
            <th>Titolo</th>
            <th>Chiave</th>
            <th>Quantità</th>
            <th>Prezzo</th>
            <%-- Rimosso <th>Azioni</th> --%>
          </tr>
          </thead>
          <tbody>
          <% for (Ordine ordine : ordini) { %>
          <tr>
            <td data-label="ID Ordine"><%= ordine.getIdOrdine() %></td>
            <td data-label="Titolo"><%= ordine.getTitolo() %></td>
            <td data-label="Chiave"><%= ordine.getChiaveGioco() %></td>
            <td data-label="Quantità"><%= ordine.getQuantita() %></td>
            <td data-label="Prezzo"><%= df.format(ordine.getPrezzo()) %> €</td> <%-- Formattazione prezzo --%>
            <%-- Rimosso <td> per le azioni --%>
          </tr>
          <% } %>
          </tbody>
        </table>
      </section>
      <%
      } else {
      %>
      <p class="no-orders-message">Non hai ancora effettuato ordini.</p>
      <%
        }
      %>

      <div class="quick-links-grid">
        <a href="<%= request.getContextPath() %>/WishlistServlet" class="quick-link-card">
          <i class="fas fa-heart quick-link-icon"></i>
          <h3>Preferiti</h3>
          <p>Visualizza i dettagli dei tuoi giochi preferiti.</p>
        </a>
        <a href="<%= request.getContextPath() %>/carrello.jsp" class="quick-link-card">
          <i class="fas fa-shopping-cart quick-link-icon"></i>
          <h3>Il mio Carrello</h3>
          <p>Controlla gli articoli nel tuo carrello.</p>
        </a>
      </div>

    </div>
  </main>

  <jsp:include page="footer.jsp" />
</div>

</body>
</html>