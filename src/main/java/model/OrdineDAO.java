package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class OrdineDAO {

    public OrdineDAO(){}

    // Recupera tutti gli ordini
    public List<Ordine> recuperaTuttiGliOrdini() {
        List<Ordine> lista = new ArrayList<>();
        String sql = "SELECT * FROM ordine";

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Ordine o = new Ordine(
                        rs.getInt("id_ordine"),
                        rs.getInt("id_cliente"),
                        rs.getString("Titolo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getInt("Quantita"),
                        rs.getDouble("Prezzo")
                );
                lista.add(o);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }


    public boolean eliminaOrdine(int idOrdine, int idCliente, String titolo, String chiaveGioco) {
        String sql = "DELETE FROM ordine WHERE id_ordine = ? AND id_cliente = ? AND titolo = ? AND Chiave_di_gioco = ?";

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idOrdine);
            ps.setInt(2, idCliente);
            ps.setString(3, titolo);
            ps.setString(4, chiaveGioco);

            int rowsAffected = ps.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }



    public boolean updateOrdine(int oldIdOrdine, int oldIdCliente, String oldTitolo, String oldChiaveGioco, Ordine newOrdineData) {
        String sql = "UPDATE ordine SET Titolo = ?, Chiave_di_gioco = ?, Quantita = ?, Prezzo = ? WHERE id_ordine = ? AND id_cliente = ? AND Titolo = ? AND Chiave_di_gioco = ?";

        try (Connection con = ConPool.getConnection();
             PreparedStatement stmt = con.prepareStatement(sql)) {

            // Imposta i NUOVI valori
            stmt.setString(1, newOrdineData.getTitolo());
            stmt.setString(2, newOrdineData.getChiaveGioco());
            stmt.setInt(3, newOrdineData.getQuantita());
            stmt.setDouble(4, newOrdineData.getPrezzo());

            // Imposta i VECCHI valori per la clausola WHERE (la chiave composita originale)
            stmt.setInt(5, oldIdOrdine);
            stmt.setInt(6, oldIdCliente);
            stmt.setString(7, oldTitolo);
            stmt.setString(8, oldChiaveGioco);

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0; // Restituisce true se almeno una riga è stata modificata
        } catch (SQLException e) {
            System.err.println("Errore nell'aggiornamento della riga ordine: " + e.getMessage());
            e.printStackTrace();
            // Lanciare una RuntimeException è un'opzione, ma loggare e ritornare false può essere più gestibile
            // throw new RuntimeException(e);
            return false;
        }
    }

    public List<Ordine> cercaOrdineById(int idOrdine) {
        List<Ordine> lista = new ArrayList<>();
        String sql = "SELECT * FROM ordine WHERE id_ordine = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idOrdine);

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Ordine o = new Ordine(
                        rs.getInt("id_ordine"),
                        rs.getInt("id_cliente"),
                        rs.getString("Titolo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getInt("Quantita"),
                        rs.getDouble("Prezzo")
                );
                lista.add(o);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return lista;
    }

    public Ordine getRigaOrdineByIdentifiers(int idOrdine, int idCliente, String titolo, String chiaveGioco) {
        Ordine rigaOrdine = null;
        String sql = "SELECT id_ordine, id_cliente, Titolo, Chiave_di_gioco, Quantita, Prezzo FROM ordine WHERE id_ordine = ? AND id_cliente = ? AND Titolo = ? AND Chiave_di_gioco = ?";

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idOrdine);
            ps.setInt(2, idCliente);
            ps.setString(3, titolo);
            ps.setString(4, chiaveGioco);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) { // Dovrebbe esserci al massimo una riga con questa chiave
                    rigaOrdine = new Ordine(
                            rs.getInt("id_ordine"),
                            rs.getInt("id_cliente"),
                            rs.getString("Titolo"),
                            rs.getString("Chiave_di_gioco"),
                            rs.getInt("Quantita"),
                            rs.getDouble("Prezzo")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("Errore nel recupero della riga ordine per identificatori: " + e.getMessage());
            e.printStackTrace();
        }
        return rigaOrdine;
    }
    public List<Ordine> getOrdiniByClienteId(int idCliente) {
        List<Ordine> lista = new ArrayList<>();
        String sql = "SELECT * FROM ordine WHERE id_cliente = ?";

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, idCliente);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Ordine o = new Ordine(
                        rs.getInt("id_ordine"),
                        rs.getInt("id_cliente"),
                        rs.getString("Titolo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getInt("Quantita"),
                        rs.getDouble("Prezzo")
                );
                lista.add(o);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public List<Ordine> cercaOrdiniByIdOrdine(int idOrdine) {
        List<Ordine> ordini = new ArrayList<>();
        String sql = "SELECT * FROM ordine WHERE id_ordine = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idOrdine);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Ordine o = new Ordine(
                        rs.getInt("id_ordine"),
                        rs.getInt("id_cliente"),
                        rs.getString("Titolo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getInt("Quantita"),
                        rs.getDouble("Prezzo")
                );
                ordini.add(o);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return ordini;
    }


}

