package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.OrdineDAO;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/EliminaOrdine")
public class EliminaOrdine extends HttpServlet {
    private OrdineDAO ordineDAO = new OrdineDAO();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            int idOrdine = Integer.parseInt(request.getParameter("idOrdine"));
            int idCliente = Integer.parseInt(request.getParameter("idCliente"));
            String titoloEncoded = request.getParameter("titolo");
            String chiaveGiocoEncoded = request.getParameter("chiaveGioco");

            String titolo = URLDecoder.decode(titoloEncoded, StandardCharsets.UTF_8);
            String chiaveGioco = URLDecoder.decode(chiaveGiocoEncoded, StandardCharsets.UTF_8);

            boolean deleted = ordineDAO.eliminaOrdine(idOrdine, idCliente, titolo, chiaveGioco);

            HttpSession session = request.getSession();
            if (deleted) {
                session.setAttribute("successMessage", "Riga ordine eliminata con successo!");
            } else {
                session.setAttribute("errorMessage", "Errore durante l'eliminazione della riga ordine.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            HttpSession session = request.getSession();
            session.setAttribute("errorMessage", "Parametri non validi per l'eliminazione.");
        }

        response.sendRedirect(request.getContextPath() + "/gestione-ordini");
    }
}
