package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Ordine;
import model.OrdineDAO;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;

@WebServlet("/ModificaOrdine")
public class ModificaOrdine extends HttpServlet {
    private OrdineDAO ordineDAO;

    @Override
    public void init() {
        ordineDAO = new OrdineDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int idOrdine = Integer.parseInt(req.getParameter("idOrdine"));
        int idCliente = Integer.parseInt(req.getParameter("idCliente"));
        String titoloEncoded = req.getParameter("titolo");
        String chiaveGiocoEncoded = req.getParameter("chiaveGioco");

        String titolo;
        String chiaveGioco;
        try {
            titolo = URLDecoder.decode(titoloEncoded, StandardCharsets.UTF_8);
            chiaveGioco = URLDecoder.decode(chiaveGiocoEncoded, StandardCharsets.UTF_8);
        } catch (Exception e) {
            HttpSession session = req.getSession();
            session.setAttribute("errorMessage", "Errore nella decodifica dei parametri per la modifica.");
            resp.sendRedirect(req.getContextPath() + "/gestione-ordini");
            return;
        }

        Ordine rigaOrdineDaModificare = ordineDAO.getRigaOrdineByIdentifiers(idOrdine, idCliente, titolo, chiaveGioco);

        if (rigaOrdineDaModificare != null) {
            req.setAttribute("rigaOrdine", rigaOrdineDaModificare);
            RequestDispatcher dispatcher = req.getRequestDispatcher("modifica-ordine.jsp");
            dispatcher.forward(req, resp);
        } else {
            HttpSession session = req.getSession();
            session.setAttribute("errorMessage", "Riga ordine non trovata.");
            resp.sendRedirect(req.getContextPath() + "/gestione-ordini");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int oldIdOrdine = Integer.parseInt(req.getParameter("idOrdine"));
        int oldIdCliente = Integer.parseInt(req.getParameter("oldIdCliente"));
        String oldTitoloEncoded = req.getParameter("oldTitolo");
        String oldChiaveGiocoEncoded = req.getParameter("oldChiaveGioco");

        String nuovoTitolo = req.getParameter("titolo");
        String nuovaChiaveGioco = req.getParameter("chiaveGioco");
        int nuovaQuantita = Integer.parseInt(req.getParameter("quantita"));
        double nuovoPrezzo = Double.parseDouble(req.getParameter("prezzo"));

        String oldTitolo;
        String oldChiaveGioco;
        try {
            oldTitolo = URLDecoder.decode(oldTitoloEncoded, StandardCharsets.UTF_8);
            oldChiaveGioco = URLDecoder.decode(oldChiaveGiocoEncoded, StandardCharsets.UTF_8);
        } catch (Exception e) {
            HttpSession session = req.getSession();
            session.setAttribute("errorMessage", "Errore nella decodifica dei dati originali.");
            resp.sendRedirect(req.getContextPath() + "/gestione-ordini");
            return;
        }

        Ordine ordineAggiornato = new Ordine(oldIdOrdine, oldIdCliente, nuovoTitolo, nuovaChiaveGioco, nuovaQuantita, nuovoPrezzo);
        boolean updated = ordineDAO.updateOrdine(oldIdOrdine, oldIdCliente, oldTitolo, oldChiaveGioco, ordineAggiornato);

        HttpSession session = req.getSession();
        if (updated) {
            session.setAttribute("successMessage", "Riga ordine aggiornata con successo!");
        } else {
            session.setAttribute("errorMessage", "Errore durante l'aggiornamento della riga ordine.");
        }

        resp.sendRedirect(req.getContextPath() + "/gestione-ordini");
    }
}
