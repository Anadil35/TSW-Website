<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Videogame" %> <%-- Corretto a Videogame --%>
<!DOCTYPE html>
<html lang="it">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Gestione Videogiochi - Game & Fun Admin</title>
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
        <a href="admin-dashboard.jsp" class="nav-item">Dashboard</a>
        <a href="gestione-videogiochi" class="nav-item current-page">Gestione Videogiochi</a> <%-- Link corrente --%>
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
      <h2>Gestione Catalogo Videogiochi</h2>

      <p class="section-description">Qui puoi visualizzare, modificare, eliminare e aggiungere nuovi videogiochi al catalogo.</p>

      <%
        List<Videogame> giochi = (List<Videogame>) request.getAttribute("videogiochi");
        if (giochi == null || giochi.isEmpty()) {
      %>
      <p class="no-data-message">Nessun videogioco disponibile nel catalogo.</p>
      <%
      } else {
      %>
      <div class="table-responsive">
        <table class="admin-table">
          <thead>
          <tr>
            <th>ID</th>
            <th>Titolo</th>
            <th>Genere</th>
            <th>Chiave di gioco</th>
            <th>Descrizione</th>
            <th>Prezzo (€)</th>
            <th>Copertina</th> <%-- Rinominato per chiarezza --%>
            <th>Produttore</th>
            <th>Azioni</th>
          </tr>
          </thead>
          <tbody>
          <%
            for (Videogame v : giochi) {
          %>
          <tr>
            <td><%= v.getId() %></td>
            <td><%= v.getTitolo() %></td>
            <td><%= v.getGenere() %></td>
            <td><%= v.getChiaveGioco()%></td>
            <td class="description-cell"><%= v.getDescrizione()%></td> <%-- Classe per stile descrizione --%>
            <td><%= String.format("%.2f", v.getPrezzo()) %></td> <%-- Rimosso € dal JSP, lo metteremo nel CSS se vogliamo --%>
            <td class="image-cell">
              <img src="<%= v.getCopertina()%>" alt="Copertina <%= v.getTitolo() %>" class="game-thumbnail">
            </td>
            <td><%= v.getProduttore() %></td>
            <td class="table-actions">
              <form action="gestione-videogiochi" method="get" class="action-form">
                <input type="hidden" name="action" value="editGame" />
                <input type="hidden" name="id_videogioco" value="<%= v.getId() %>" />
                <button type="submit" class="action-button edit-button"><i class="fas fa-edit"></i> Modifica</button>
              </form>
              <form action="gestione-videogiochi" method="get" class="action-form" onsubmit="return confirm('Sei sicuro di voler eliminare questo videogioco?');">
                <input type="hidden" name="action" value="deleteGame" />
                <input type="hidden" name="id_videogioco" value="<%= v.getId() %>" />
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

      <h2>Aggiungi Nuovo Videogioco</h2>
      <div class="form-section">
        <form action="gestione-videogiochi" method="post" class="admin-form"> <%-- Rimosso enctype="multipart/form-data" se non fai upload file --%>
          <input type="hidden" name="action" value="addGame" />

          <div class="form-group">
            <label for="titolo">Titolo:</label>
            <input type="text" id="titolo" name="titolo" required />
          </div>

          <div class="form-group">
            <label for="genere">Genere:</label>
            <input type="text" id="genere" name="genere"/>
          </div>

          <div class="form-group">
            <label for="descrizione">Descrizione:</label>
            <textarea id="descrizione" name="descrizione"></textarea>
          </div>

          <div class="form-group">
            <label for="prezzo">Prezzo (€):</label>
            <input type="number" id="prezzo" name="prezzo" step="0.01" required />
          </div>

          <div class="form-group">
            <label for="chiaveGioco">Chiave Gioco:</label>
            <input type="text" id="chiaveGioco" name="chiaveGioco" required />
          </div>

          <div class="form-group">
            <label for="copertina">URL Copertina:</label>
            <input type="text" id="copertina" name="copertina" />
          </div>

          <div class="form-group">
            <label for="produttore">Produttore:</label>
            <input type="text" id="produttore" name="produttore" />
          </div>

          <button type="submit" class="btn submit-btn"><i class="fas fa-plus-circle"></i> Aggiungi Videogioco</button>
        </form>
      </div>
    </div>
  </main>

</div> <%-- Chiusura admin-wrapper --%>

</body>
</html>