package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CarrelloItem;
import model.CarrelloItemDAO;
import model.Videogame;
import model.VideogameDAO;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/aggiungiAlCarrello")
public class AggiungiAlCarrelloServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idCliente = (Integer) session.getAttribute("id_cliente");
        int idVideogioco = Integer.parseInt(request.getParameter("id"));

        VideogameDAO giocoDAO = new VideogameDAO();
        Videogame gioco = giocoDAO.getGiocoPerId(idVideogioco);

        if (gioco == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Videogioco non trovato.");
            return;
        }

        if (idCliente == null) {
            //  Utente NON loggato → salva in sessione
            List<CarrelloItem> carrello = (List<CarrelloItem>) session.getAttribute("carrello");

            if (carrello == null) {
                carrello = new ArrayList<>();
                session.setAttribute("carrello", carrello);
            }

            boolean trovato = false;
            for (CarrelloItem item : carrello) {
                if (item.getChiaveGioco().equals(gioco.getChiaveGioco())) {
                    item.setQuantita(item.getQuantita() + 1);
                    trovato = true;
                    break;
                }
            }

            if (!trovato) {
                CarrelloItem nuovo = new CarrelloItem();
                nuovo.setIdVideogioco(gioco.getId());
                nuovo.setTitolo(gioco.getTitolo());
                nuovo.setChiaveGioco(gioco.getChiaveGioco());
                nuovo.setQuantita(1);
                nuovo.setPrezzo(gioco.getPrezzo());
                nuovo.setCopertina(gioco.getCopertina());
                carrello.add(nuovo);
            }

        } else {
            // 🔹 Utente loggato → salva nel DB
            String titolo = gioco.getTitolo();
            String chiave = gioco.getChiaveGioco();

            CarrelloItemDAO carrelloDAO = new CarrelloItemDAO();
            carrelloDAO.aggiungiAlCarrello(idCliente, titolo, chiave, 1);
        }

        response.sendRedirect("carrello.jsp");
    }
}
