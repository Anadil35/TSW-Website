package model;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CustomerDAO {

        public List<Customer> getCustomers() throws SQLException {
            List<Customer> customers = new ArrayList<Customer>();

            String sql = "select * from cliente";

            try(Connection conn=ConPool.getConnection();
            PreparedStatement ps=conn.prepareStatement(sql);
            ResultSet rs=ps.executeQuery()) {

                while (rs.next()) {
                    Customer c = new Customer();
                    c.setIdCliente(rs.getInt(1));
                    c.setNome(rs.getString(2));
                    c.setCognome(rs.getString(3));
                    c.setIndirizzo(rs.getString(4));
                    c.setEmail(rs.getString(5));
                    c.setPassword(rs.getString(6));

                    customers.add(c);
                }
            }

            return customers;
        }

        // Cerca un cliente tramite email
        public Customer findByEmail(String email) throws SQLException {
            Customer customer = null;
            String sql = "SELECT * FROM cliente WHERE Email = ?";
            try (Connection conn = ConPool.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, email);
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        customer = new Customer();
                        customer.setIdCliente(rs.getInt("id_cliente"));
                        customer.setNome(rs.getString("Nome"));
                        customer.setCognome(rs.getString("Cognome"));
                        customer.setIndirizzo(rs.getString("Indirizzo"));
                        customer.setEmail(rs.getString("Email"));
                        customer.setPassword(rs.getString("Password")); // hash salvato
                    }
                }
            }
            return customer;
        }

        // Login: verifica password con PasswordUtil
        public Customer login(String email, String password) throws SQLException {
            Customer customer = findByEmail(email);
            if (customer != null) {
                if (PasswordUtil.checkPassword(password, customer.getPassword())) {
                    return customer;
                }
            }
            return null;
        }

        // Inserisce un nuovo cliente (password già hashata)
        public boolean insert(Customer customer) throws SQLException {
            String sql = "INSERT INTO cliente (Nome, Cognome, Indirizzo, Email, Password) VALUES (?, ?, ?, ?, ?)";
            try (Connection conn = ConPool.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

                ps.setString(1, customer.getNome());
                ps.setString(2, customer.getCognome());
                ps.setString(3, customer.getIndirizzo());
                ps.setString(4, customer.getEmail());
                ps.setString(5, customer.getPassword());

                int affectedRows = ps.executeUpdate();
                if (affectedRows == 0) {
                    return false;
                }

                try (ResultSet generatedKeys = ps.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        customer.setIdCliente(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        }

        // Esempio di aggiornamento cliente
        public boolean update(Customer customer) throws SQLException {
            String sql = "UPDATE cliente SET Nome = ?, Cognome = ?, Indirizzo = ?, Email = ?, Password = ? WHERE id_cliente = ?";
            try (Connection conn = ConPool.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, customer.getNome());
                ps.setString(2, customer.getCognome());
                ps.setString(3, customer.getIndirizzo());
                ps.setString(4, customer.getEmail());
                ps.setString(5, customer.getPassword());
                ps.setInt(6, customer.getIdCliente());

                int affectedRows = ps.executeUpdate();
                return affectedRows > 0;
            }
        }

        // Esempio di eliminazione cliente
        public boolean delete(int idCliente) throws SQLException {
            String sql = "DELETE FROM cliente WHERE id_cliente = ?";
            try (Connection conn = ConPool.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setInt(1, idCliente);
                int affectedRows = ps.executeUpdate();
                return affectedRows > 0;
            }
        }

    public Customer findById(int id) {
        Customer customer = null;
        String sql = "SELECT * FROM cliente WHERE id_cliente = ?";

        try (Connection conn = ConPool.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    customer = new Customer();
                    customer.setIdCliente(rs.getInt("id_cliente"));
                    customer.setNome(rs.getString("Nome"));
                    customer.setCognome(rs.getString("Cognome"));
                    customer.setIndirizzo(rs.getString("Indirizzo"));
                    customer.setEmail(rs.getString("Email"));
                    customer.setPassword(rs.getString("Password")); // hash salvata
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return customer;
    }

    public boolean existsByEmail(String email) throws SQLException {
        String sql = "SELECT 1 FROM cliente WHERE email = ?";
        try (Connection con = ConPool.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        }
    }
}