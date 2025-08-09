package controller;


import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Videogame;
import model.VideogameDAO;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/gestione-videogiochi")
public class GestioneVideogioco extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        VideogameDAO videogiocoDAO = new VideogameDAO();

        String action = request.getParameter("action");

        try {
            if ("deleteGame".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id_videogioco"));
                Videogame vg = videogiocoDAO.getGiocoPerId(id);
                if (vg != null) {
                    videogiocoDAO.deleteVideogame(vg);
                    response.sendRedirect("gestione-videogiochi");
                    return;
                }
            } else if ("editGame".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id_videogioco"));
                Videogame vg = videogiocoDAO.getGiocoPerId(id);
                if (vg != null) {
                    request.setAttribute("videogioco", vg); // per precompilare il form
                    RequestDispatcher dispatcher = request.getRequestDispatcher("modifica-videogioco.jsp");
                    dispatcher.forward(request, response);
                    return; // evita di continuare oltre
                }
            }

            List<Videogame> videogiochi = videogiocoDAO.getTuttiIGiochi();
            request.setAttribute("videogiochi", videogiochi);
            RequestDispatcher dispatcher = request.getRequestDispatcher("gestione-videogiochi.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Errore nella gestione dei videogiochi", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        VideogameDAO dao = new VideogameDAO();

        try {
            int id = 0;
            try {
                id = Integer.parseInt(request.getParameter("id_videogioco"));
            } catch (NumberFormatException ignored) {}

            String titolo = request.getParameter("titolo");
            String genere = request.getParameter("genere");
            String descrizione = request.getParameter("descrizione");
            double prezzo = Double.parseDouble(request.getParameter("prezzo"));
            String chiave = request.getParameter("chiaveGioco");
            String copertina = request.getParameter("copertina");
            String produttore = request.getParameter("produttore");

            Videogame gioco = new Videogame(id, titolo, genere, descrizione, prezzo, chiave, copertina, produttore);

            if (id > 0) {
                dao.doUpdate(gioco);
            } else {
                dao.addVideogame(gioco);
            }

            response.sendRedirect("gestione-videogiochi");

        } catch (Exception e) {
            throw new ServletException("Errore durante salvataggio videogioco", e);
        }
    }

}
