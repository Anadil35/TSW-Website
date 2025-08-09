package controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Videogame;
import model.VideogameDAO;
import model.WishlistItemDAO;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/aggiungiAllaWishlist")
public class AggiungiWishlistServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idCliente = (Integer) session.getAttribute("id_cliente");

        if (idCliente == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int idVideogioco = Integer.parseInt(request.getParameter("id"));

        VideogameDAO giocoDAO = new VideogameDAO();
        Videogame gioco = giocoDAO.getGiocoPerId(idVideogioco);

        if (gioco != null) {
            String titolo = gioco.getTitolo();
            String chiave = gioco.getChiaveGioco();

            WishlistItemDAO dao = new WishlistItemDAO();

            // ✅ CONTROLLO per evitare duplicati
            if (!dao.esisteInWishlist(idCliente, titolo, chiave)) {
                dao.aggiungiAWishlist(idCliente, titolo, chiave);
            }
        }

        response.sendRedirect("WishlistServlet");
    }
}
