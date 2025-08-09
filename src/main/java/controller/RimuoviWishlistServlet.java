package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.WishlistItemDAO;
import model.Videogame;
import model.VideogameDAO;

import java.io.IOException;

@WebServlet("/rimuoviWishlist")
public class RimuoviWishlistServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        Integer idCliente = (Integer) session.getAttribute("id_cliente");

        if (idCliente == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int idVideogioco = Integer.parseInt(request.getParameter("idVideogioco"));

        // Recupera il titolo tramite ID
        VideogameDAO gameDAO = new VideogameDAO();
        Videogame gioco = gameDAO.getGiocoPerId(idVideogioco);

        if (gioco != null) {
            String titolo = gioco.getTitolo();

            WishlistItemDAO wishlistDAO = new WishlistItemDAO();
            wishlistDAO.rimuoviDaWishlist(idCliente, titolo); // oppure usa chiave se è univoca
        }

        response.sendRedirect("WishlistServlet");
    }
}
