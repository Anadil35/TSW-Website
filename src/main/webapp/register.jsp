<%--
  Created by IntelliJ IDEA.
  User: Somnus-Fisso
  Date: 30/05/2025
  Time: 01:35
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Game & Fun - Registrati</title>

    <link rel="stylesheet" href="css/register.css"> <%-- <-- COLLEGAMENTO AL FILE CSS ESTERNO --%>

</head>
<body>
<div class="container">
    <div class="left-panel">
        <div class="logo">
            <a href="index.jsp">
                <img src="images/logo.png" alt="Game & Fun Logo" title="Torna alla home">
            </a>
        </div>

        <div class="registration-form-container">
            <h2>Registrati</h2>
            <form action="${pageContext.request.contextPath}/RegisterServlet" method="post">
                <div class="input-group">
                    <label for="nome">Nome</label>
                    <input type="text" id="nome" name="nome" placeholder="Il tuo nome" required>
                </div>

                <div class="input-group">
                    <label for="cognome">Cognome</label>
                    <input type="text" id="cognome" name="cognome" placeholder="Il tuo cognome" required>
                </div>

                <div class="input-group">
                    <label for="indirizzo">Indirizzo</label>
                    <input type="text" id="indirizzo" name="indirizzo" placeholder="Il tuo indirizzo" required>
                </div>

                <div class="input-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="La tua email" required>
                    <div id="email-feedback" style="color: red; font-size: 0.9em; margin-top: 4px;"></div>
                </div>

                <div class="input-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Crea una password" required>
                </div>

                <div id="password-requirements" style="display: none; font-size: 0.9em; color: #555; margin-top: 5px; border: 1px solid #ccc; padding: 10px; border-radius: 5px; background-color: #f9f9f9;">
                    La password deve contenere:
                    <ul style="margin-top: 5px; padding-left: 20px;">
                        <li>Almeno 8 caratteri</li>
                        <li>Almeno una lettera maiuscola</li>
                        <li>Almeno una lettera minuscola</li>
                        <li>Almeno un numero</li>
                        <li>Almeno un carattere speciale (!@#$%^&*)</li>
                    </ul>
                </div>


                <button type="submit" class="btn-primary">Registrati</button>

                <c:if test="${not empty errors}">
                    <div class="error-messages" style="color: red;">
                        <ul>
                            <c:forEach var="error" items="${errors}">
                                <li>${error}</li>
                            </c:forEach>
                        </ul>
                    </div>
                </c:if>

            </form>
            <p class="login-link">Hai già un account? <a href="login.jsp">Accedi</a></p>
        </div>
    </div>

    <div class="right-panel">
    </div>
</div>
<script src="js/validateEmail.js"></script>
<script src="js/passwordValidation.js"></script>
</body>
</html>