package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CarrelloItemDAO {

    public void aggiungiAlCarrello(int idCliente, String titolo, String chiaveGioco, int quantita) {
        String sql = """
        INSERT INTO carrello (id_cliente, titolo, chiave_di_gioco, quantita)
        VALUES (?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE quantita = quantita + ?
    """;

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idCliente);
            ps.setString(2, titolo);
            ps.setString(3, chiaveGioco);
            ps.setInt(4, quantita);
            ps.setInt(5, quantita);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<CarrelloItem> getCarrelloPerCliente(int idCliente) {
        List<CarrelloItem> lista = new ArrayList<>();

        String sql = """
        SELECT 
            c.id_cliente,
            c.titolo,
            c.chiave_di_gioco,
            c.quantita,
            v.id_videogioco,
            v.prezzo,
            v.urlCopertina
        FROM 
            carrello c
        JOIN 
            videogioco v 
        ON 
            c.titolo = v.titolo AND c.chiave_di_gioco = v.chiave_di_gioco
        WHERE 
            c.id_cliente = ?
    """;

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCliente);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    CarrelloItem item = new CarrelloItem();
                    item.setIdCliente(rs.getInt("id_cliente"));
                    item.setTitolo(rs.getString("titolo"));
                    item.setChiaveGioco(rs.getString("chiave_di_gioco"));
                    item.setQuantita(rs.getInt("quantita"));
                    item.setIdVideogioco(rs.getInt("id_videogioco"));
                    item.setPrezzo(rs.getDouble("prezzo"));
                    item.setCopertina(rs.getString("urlCopertina")); // ← immagine del gioco

                    lista.add(item);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }


    public void rimuoviDaCarrello(int idCliente, String titolo, String chiaveGioco) {
        String sql = "DELETE FROM carrello WHERE id_cliente = ? AND titolo = ? AND chiave_di_gioco = ?";

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCliente);
            ps.setString(2, titolo);
            ps.setString(3, chiaveGioco);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

