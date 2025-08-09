package model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class VideogameDAO {
    public List<Videogame> getTuttiIGiochi() throws SQLException {
        List<Videogame> lista = new ArrayList<Videogame>();
        String query = "SELECT * FROM videogioco";

        try {
            Connection conn = ConPool.getConnection();
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery(query);

            while (rs.next()) {
                Videogame v = new Videogame(
                        rs.getInt("id_videogioco"),
                        rs.getString("Titolo"),
                        rs.getString("Genere"),
                        rs.getString("Descrizione"),
                        rs.getDouble("Prezzo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getString("urlCopertina"),
                        rs.getString("Produttore")
                );
                lista.add(v);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return lista;
    }

    public static Videogame getGiocoPerTitolo(String titolo) {
        String query = "SELECT * FROM videogioco WHERE Titolo = ?";
        try (Connection conn = ConPool.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, titolo);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new Videogame(
                        rs.getInt("id_videogioco"),
                        rs.getString("Titolo"),
                        rs.getString("Genere"),
                        rs.getString("Descrizione"),
                        rs.getDouble("Prezzo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getString("urlCopertina"),
                        rs.getString("Produttore")
                        );
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        return null;
    }

    public void addVideogame(Videogame vg) throws SQLException {
        String sql = "INSERT INTO videogioco (Titolo, Genere, Descrizione, Prezzo, Chiave_di_gioco, urlCopertina, Produttore) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, vg.getTitolo());
            ps.setString(3, vg.getGenere());
            ps.setString(2, vg.getDescrizione());
            ps.setDouble(4, vg.getPrezzo());
            ps.setString(5, vg.getChiaveGioco());
            ps.setString(6, vg.getCopertina());
            ps.setString(7, vg.getProduttore());

            ps.executeUpdate();

            // opzionale: aggiorni l'id nell'oggetto Videogame
            try (ResultSet rs = ps.getGeneratedKeys()) {
                if (rs.next()) {
                    vg.setId(rs.getInt(1)); // salva l'id se ti serve
                }
            }
        }
    }

    //Metodo per aggiornare un videogioco
    public void doUpdate(Videogame videogame) {
        String query = "UPDATE videogioco SET Titolo = ?, Genere = ?, Descrizione = ?, Prezzo = ?, Chiave_di_gioco = ?, urlCopertina = ?, Produttore = ? WHERE id_videogioco = ?";

        try (Connection conn = ConPool.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, videogame.getTitolo());
            stmt.setString(2, videogame.getGenere());
            stmt.setString(3, videogame.getDescrizione());
            stmt.setDouble(4, videogame.getPrezzo());
            stmt.setString(5, videogame.getChiaveGioco());
            stmt.setString(6, videogame.getCopertina());
            stmt.setString(7, videogame.getProduttore());
            stmt.setInt(8, videogame.getId());

            int affectedRows = stmt.executeUpdate();

            if (affectedRows == 0) {
                System.out.println("Nessun videogioco aggiornato con ID: " + videogame.getId());
            }

        } catch (SQLException e) {
            System.err.println("Errore durante l'aggiornamento del videogioco: " + e.getMessage());
            throw new RuntimeException("Errore database durante l'aggiornamento del videogioco.", e);
        }
    }

    public void deleteVideogame(Videogame videogame) throws SQLException {
        String sql = "DELETE FROM videogioco WHERE id_videogioco = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, videogame.getId());
            ps.executeUpdate();
        }
    }

    public Videogame getGiocoPerId(int productId) {
        String query = "SELECT id_videogioco, Titolo, Genere, Descrizione, Prezzo, Chiave_di_gioco, urlCopertina, Produttore FROM videogioco WHERE id_videogioco = ?";

        try (Connection conn = ConPool.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setInt(1, productId);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return new Videogame(
                            rs.getInt("id_videogioco"),
                            rs.getString("Titolo"),
                            rs.getString("Genere"),
                            rs.getString("Descrizione"),
                            rs.getDouble("Prezzo"),
                            rs.getString("Chiave_di_gioco"),
                            rs.getString("urlCopertina"),
                            rs.getString("Produttore")
                    );
                }
            }
        } catch (SQLException e) {
            System.err.println("Errore durante il recupero del videogioco con ID " + productId + ": " + e.getMessage());
            throw new RuntimeException("Errore database durante il recupero per ID", e);
        }
        return null;

    }

    public static List<Videogame> cercaPerTitolo(String query) throws SQLException {
        List<Videogame> lista = new ArrayList<>();
        String sql = "SELECT * FROM videogioco WHERE LOWER(Titolo) LIKE ?";

        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, "%" + query.toLowerCase() + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Videogame v = new Videogame();
                v.setId(rs.getInt("id_videogioco"));
                v.setTitolo(rs.getString("Titolo"));
                v.setGenere(rs.getString("Genere"));
                v.setDescrizione(rs.getString("Descrizione"));
                v.setPrezzo(rs.getDouble("Prezzo"));
                v.setChiaveGioco(rs.getString("Chiave_di_gioco"));
                v.setProduttore(rs.getString("Produttore"));
                v.setCopertina(rs.getString("urlCopertina"));
                lista.add(v);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return lista;
    }

    public Videogame getGiocoPerChiave(String chiaveGioco) {
        String query = "SELECT * FROM videogioco WHERE Chiave_di_gioco = ?";
        try (Connection conn = ConPool.getConnection();
             PreparedStatement stmt = conn.prepareStatement(query)) {

            stmt.setString(1, chiaveGioco);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                return new Videogame(
                        rs.getInt("id_videogioco"),
                        rs.getString("Titolo"),
                        rs.getString("Genere"),
                        rs.getString("Descrizione"),
                        rs.getDouble("Prezzo"),
                        rs.getString("Chiave_di_gioco"),
                        rs.getString("urlCopertina"),
                        rs.getString("Produttore")
                );
            }
        } catch (SQLException e) {
            throw new RuntimeException("Errore durante getGiocoPerChiave()", e);
        }

        return null;
    }

}