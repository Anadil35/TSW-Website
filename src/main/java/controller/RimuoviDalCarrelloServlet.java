package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


import java.io.IOException;
import java.util.List;

import model.CarrelloItem;
import model.CarrelloItemDAO;



@WebServlet("/rimuoviDalCarrello")
public class RimuoviDalCarrelloServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        Integer idCliente = (Integer) session.getAttribute("id_cliente");

        String titolo = request.getParameter("titolo");
        String chiave = request.getParameter("chiave");

        if (titolo != null && chiave != null) {
            if (idCliente != null) {
                // ✅ Utente loggato: rimozione dal DB
                CarrelloItemDAO dao = new CarrelloItemDAO();
                dao.rimuoviDaCarrello(idCliente, titolo, chiave);
            } else {
                // ✅ Utente non loggato: rimozione dalla sessione
                List<CarrelloItem> carrello = (List<CarrelloItem>) session.getAttribute("carrello");
                if (carrello != null) {
                    carrello.removeIf(item ->
                            item.getTitolo().equals(titolo) &&
                                    item.getChiaveGioco().equals(chiave));
                }
            }
        }

        // ✅ In ogni caso, torna al carrello
        response.sendRedirect("carrello.jsp");
    }
}


