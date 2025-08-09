<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Videogame" %>
<!DOCTYPE html>
<html lang="it"> <%-- Aggiunto lang per standard --%>
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Modifica Videogioco - Game & Fun Admin</title> <%-- Titolo più descrittivo --%>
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
        <a href="admin-dashboard.jsp" class="nav-item">Dashboard</a>
        <a href="gestione-videogiochi" class="nav-item current-page">Gestione Videogiochi</a> <%-- current-page per evidenziare --%>
        <a href="gestione-utenti" class="nav-item">Gestione Utenti</a>
        <a href="gestione-ordini" class="nav-item">Gestione Ordini</a>
        <form action="logout" method="get" class="logout-form">
          <button type="submit" class="logout-button"><i class="fas fa-sign-out-alt"></i> Logout</button>
        </form>
      </nav>
    </div>
  </header>

  <main class="admin-main-content">
    <div class="container">
      <h2>Modifica Videogioco</h2> <%-- Usato h2 e centrato --%>

      <%
        Videogame v = (Videogame) request.getAttribute("videogioco");
        if (v == null) {
      %>
      <p class="no-data-message">Errore: videogioco non trovato.</p> <%-- Aggiunta classe per stile messaggio --%>
      <%
      } else {
      %>
      <div class="form-section"> <%-- Classe per raggruppare e stilizzare il form --%>
        <form action="gestione-videogiochi" method="post" class="admin-form"> <%-- Classe per stile form --%>
          <input type="hidden" name="action" value="editGame" />
          <input type="hidden" name="id_videogioco" value="<%= v.getId() %>" />

          <div class="form-group"> <%-- Gruppi per label e input --%>
            <label for="titolo">Titolo:</label>
            <input type="text" name="titolo" id="titolo" value="<%= v.getTitolo() %>" required />
          </div>

          <div class="form-group">
            <label for="genere">Genere:</label>
            <input type="text" name="genere" id="genere" value="<%= v.getGenere() %>" />
          </div>

          <div class="form-group">
            <label for="descrizione">Descrizione:</label>
            <textarea name="descrizione" id="descrizione" rows="5"><%= v.getDescrizione() %></textarea>
          </div>

          <div class="form-group">
            <label for="prezzo">Prezzo (€):</label>
            <input type="number" step="0.01" name="prezzo" id="prezzo" value="<%= v.getPrezzo() %>" />
          </div>

          <div class="form-group">
            <label for="chiaveGioco">Chiave di gioco:</label>
            <input type="text" name="chiaveGioco" id="chiaveGioco" value="<%= v.getChiaveGioco() %>" />
          </div>

          <div class="form-group">
            <label for="copertina">URL Copertina:</label>
            <input type="text" name="copertina" id="copertina" value="<%= v.getCopertina() %>" />
          </div>

          <div class="form-group">
            <label for="produttore">Produttore:</label>
            <input type="text" name="produttore" id="produttore" value="<%= v.getProduttore() %>" />
          </div>

          <button type="submit" class="btn submit-btn">Salva Modifiche</button> <%-- Classe per stile bottone --%>
        </form>
      </div>
      <%
        }
      %>
      <p style="text-align: center; margin-top: 20px;">
        <a href="gestione-videogiochi" class="action-button edit-button">Torna alla lista dei videogiochi</a> <%-- Usato stile action-button --%>
      </p>
    </div>
  </main>
</div>

</body>
</html>