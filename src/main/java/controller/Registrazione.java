package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Customer;
import model.CustomerDAO;
import model.PasswordUtil;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

//fatta bene spero

@WebServlet("/RegisterServlet")
public class Registrazione extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String nome = request.getParameter("nome");
        String cognome = request.getParameter("cognome");
        String indirizzo = request.getParameter("indirizzo");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        List<String> errors = new ArrayList<>();
        String passwordPattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\\d)(?=.*[!@#$%^&*]).{8,}$";

        // Validazioni base
        if (nome == null || nome.trim().isEmpty()) errors.add("Il nome è obbligatorio.");
        if (cognome == null || cognome.trim().isEmpty()) errors.add("Il cognome è obbligatorio.");
        if (indirizzo == null || indirizzo.trim().isEmpty()) errors.add("L'indirizzo è obbligatorio.");
        if (email == null || email.trim().isEmpty() || !email.contains("@")) errors.add("Email non valida.");
        if (password == null || !password.matches(passwordPattern)) errors.add("La password deve contenere almeno 8 caratteri, una lettera maiuscola, " +
                "una minuscola, un numero e un carattere speciale (!@#$%^&*).");

        if (!errors.isEmpty()) {
            request.setAttribute("errors", errors);
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }

        String passwordCifrata = PasswordUtil.hashPassword(password);

        Customer nuovo = new Customer();
        nuovo.setNome(nome);
        nuovo.setCognome(cognome);
        nuovo.setIndirizzo(indirizzo);
        nuovo.setEmail(email);
        nuovo.setPassword(passwordCifrata);

        CustomerDAO dao = new CustomerDAO();

        try {
            dao.insert(nuovo);
            response.sendRedirect("index.jsp");
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erroreRegistrazione", "Errore del server.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}



