package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import model.CarrelloItem;
import model.Customer;
import model.ConPool;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("utente") == null) {
            // Non loggato, rimanda a login
            response.sendRedirect("login.jsp");
            return;
        }

        Customer cliente = (Customer) session.getAttribute("utente");
        int idCliente = cliente.getIdCliente();

        List<CarrelloItem> carrello = (List<CarrelloItem>) session.getAttribute("carrello");

        if (carrello == null || carrello.isEmpty()) {
            // Carrello vuoto, torna al carrello
            response.sendRedirect("carrello.jsp");
            return;
        }

        String sql = "INSERT INTO ordine (id_ordine, id_cliente, Titolo, Chiave_di_gioco, Quantita, Prezzo) VALUES (?, ?, ?, ?, ?, ?)";
        int idOrdine=1;

        try (Connection conn = ConPool.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            String sqlMaxId = "SELECT MAX(id_ordine) FROM ordine";
            try (PreparedStatement stmtMax = conn.prepareStatement(sqlMaxId);
                 ResultSet rs = stmtMax.executeQuery()) {
                if (rs.next()) {
                    idOrdine = rs.getInt(1) + 1;
                }
            }

            conn.setAutoCommit(false); // Inizio transazione

            for (CarrelloItem item : carrello) {
                stmt.setInt(1, idOrdine);
                stmt.setInt(2, idCliente);
                stmt.setString(3, item.getTitolo());
                stmt.setString(4, item.getChiaveGioco());
                stmt.setInt(5, item.getQuantita());
                stmt.setDouble(6, item.getPrezzo());

                stmt.addBatch();
            }

            stmt.executeBatch();
            // Svuota anche il carrello nel database
            try (PreparedStatement deleteStmt = conn.prepareStatement("DELETE FROM carrello WHERE id_cliente = ?")) {
                deleteStmt.setInt(1, idCliente);
                deleteStmt.executeUpdate();
            }
            conn.commit();

            // Svuota il carrello
            session.removeAttribute("carrello");

            // Redirect pagina conferma ordine
            response.sendRedirect("ordineConfermato.jsp");  //da creare

        } catch (SQLException e) {
            e.printStackTrace();
            try {
                if (!ConPool.getConnection().getAutoCommit()) {
                    ConPool.getConnection().rollback();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            request.setAttribute("errore", "Errore nel salvataggio dell'ordine. Riprova più tardi.");
            request.getRequestDispatcher("carrello.jsp").forward(request, response);
        }
    }
}
