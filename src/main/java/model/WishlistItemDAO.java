package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class WishlistItemDAO {

    public void aggiungiAWishlist(int idCliente, String titolo, String chiave) {
        try (Connection con = ConPool.getConnection()) {
            String query = "INSERT INTO wishlist (id_cliente, Titolo, Chiave_di_gioco) VALUES (?, ?, ?)";
            try (PreparedStatement ps = con.prepareStatement(query)) {
                ps.setInt(1, idCliente);
                ps.setString(2, titolo);
                ps.setString(3, chiave);
                ps.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public boolean esisteInWishlist(int idCliente, String titolo, String chiaveGioco) {
        try (Connection con = ConPool.getConnection()) {
            String sql = "SELECT 1 FROM wishlist WHERE id_cliente = ? AND titolo = ? AND chiave_di_gioco = ?";
            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setInt(1, idCliente);
                ps.setString(2, titolo);
                ps.setString(3, chiaveGioco);
                try (ResultSet rs = ps.executeQuery()) {
                    return rs.next();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<WishlistItem> getWishlistPerCliente(int idCliente) {
        List<WishlistItem> lista = new ArrayList<>();
        try (Connection con = ConPool.getConnection()) {
            String query = "SELECT * FROM wishlist WHERE id_cliente = ?";
            try (PreparedStatement ps = con.prepareStatement(query)) {
                ps.setInt(1, idCliente);
                try (ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        lista.add(new WishlistItem(
                                rs.getInt("id_cliente"),
                                rs.getString("Titolo"),
                                rs.getString("Chiave_di_gioco")
                        ));
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public void rimuoviDaWishlist(int idCliente, String titolo) {
        try (Connection con = ConPool.getConnection()) {
            String query = "DELETE FROM wishlist WHERE id_cliente = ? AND Titolo = ?";
            try (PreparedStatement ps = con.prepareStatement(query)) {
                ps.setInt(1, idCliente);
                ps.setString(2, titolo);
                ps.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}

