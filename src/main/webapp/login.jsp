<%--
  Created by IntelliJ IDEA.
  User: Somnus-Fisso
  Date: 30/05/2025
  Time: 01:35
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Game & Fun - Accedi</title>

    <link rel="stylesheet" href="css/login.css"> <%-- <-- COLLEGAMENTO AL FILE CSS ESTERNO --%>

</head>
<body>
<div class="container">
    <div class="left-panel">
        <div class="logo">
            <a href="index.jsp">
                <img src="images/logo.png" alt="Game & Fun Logo" title="Torna alla home">
            </a>
        </div>

        <div class="login-form-container">
            <h2>Accedi</h2>

            <% String errore = (String) request.getAttribute("erroreLogin");
                if (errore != null) { %>
            <div class="errore">
                <%= errore %>
            </div>
            <% } %>

            <form action="LoginServlet" method="post">
                <div class="input-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="La tua email" required>
                </div>
                <div class="input-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="********" required>
                </div>
                <button type="submit" class="btn-primary">Accedi</button>
            </form>
            <p class="signup-link">Non hai un account? <a href="register.jsp">Registrati</a></p>
        </div>
    </div>

    <div class="right-panel">
    </div>
</div>
</body>
</html>