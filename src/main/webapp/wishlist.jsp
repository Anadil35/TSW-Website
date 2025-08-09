<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="model.Videogame" %>
<%@ page import="model.Customer" %>

<%
    Customer utente= (Customer) session.getAttribute("utente");
    if (utente==null){
        response.sendRedirect("login.jsp");
        return;
    }
%>


<!DOCTYPE html>
<html lang="it">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>La mia Wishlist - Game & Fun</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <link rel="stylesheet" href="css/home.css">
    <link rel="stylesheet" href="css/header.css">
    <link rel="stylesheet" href="css/spider.css">
    <link rel="stylesheet" href="css/wishlist.css">
    <link rel="stylesheet" href="css/footer.css">

    <script src="js/ricerca.js"></script>
</head>
<body>

<jsp:include page="header.jsp" />

<div class="wishlist-page-content" style="max-width: 1200px; margin: 40px auto; padding-top: 60px;">
    <h1 style="text-align: center; margin-bottom: 30px;">La mia Wishlist</h1>

    <%
        List<Videogame> wishlistItems = (List<Videogame>) request.getAttribute("wishlistItems");
        if (wishlistItems == null || wishlistItems.isEmpty()) {
    %>
    <p style="text-align: center; color: #ccc;">La tua wishlist è vuota. Inizia ad aggiungere alcuni prodotti!</p>
    <%
    } else {
    %>
    <div class="wishlist-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 250px)); justify-content: center; gap: 30px;">
        <%
            // Ciclo che itera sui giochi nella wishlist
            for (Videogame item : wishlistItems) {
        %>
        <div class="wishlist-item" style="background-color: #1e1e1e; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 10px rgba(0,0,0,0.6); position: relative; transition: transform 0.3s;">
            <form onsubmit="return false;" class="wishlist-form" data-id="<%= item.getId() %>">
                <button type="button" class="remove-from-wishlist" title="Rimuovi dalla Wishlist" onclick="confermaRimozione(this)"
                        style="position: absolute; top: 10px; right: 10px; background: #ff3c3c; color: white; border: none; border-radius: 50%; font-size: 18px; width: 32px; height: 32px; cursor: pointer;">
                    &times;
                </button>
            </form>

            <!-- Collega l'immagine della copertina alla pagina videogioco.jsp -->
            <a href="videogioco?titolo=<%= item.getTitolo() %>">
                <img src="<%= item.getCopertina() %>" alt="<%= item.getTitolo() %>" style="width: 100%; max-height: 370px; object-fit: cover; display: block; border-bottom: 1px solid #333;">
            </a>

            <div class="wishlist-item-details" style="padding: 15px; text-align: center;">
                <h3 style="margin: 0; font-size: 1.1rem; color: #fff;"><%= item.getTitolo() %></h3>
                <p style="color: #ccc; margin-top: 8px; font-size: 1rem;">€ <%= String.format("%.2f", item.getPrezzo()) %></p>
            </div>
        </div>
        <%
            }
        %>
    </div>
    <%
        }
    %>
</div>


<script>
    function confermaRimozione(button) {
        const form = button.closest('form');
        const idVideogioco = form.dataset.id;

        Swal.fire({
            title: 'Rimuovere dalla wishlist?',
            text: "Sei sicuro di voler rimuovere questo prodotto?",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#ff3c3c',
            cancelButtonColor: '#333',
            confirmButtonText: 'Sì, rimuovi',
            cancelButtonText: 'Annulla'
        }).then((result) => {
            if (result.isConfirmed) {
                const postForm = document.createElement('form');
                postForm.method = 'post';
                postForm.action = '<%= request.getContextPath() %>/rimuoviWishlist';

                const input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'idVideogioco';
                input.value = idVideogioco;

                postForm.appendChild(input);
                document.body.appendChild(postForm);
                postForm.submit();
            }
        });
    }
</script>
<jsp:include page="footer.jsp" />
</body>
</html>