package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Customer;
import model.CustomerDAO;
import model.CarrelloItem;
import model.CarrelloItemDAO;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/LoginServlet")
public class Login extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null ||  password == null || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("erroreLogin", "Email e password sono obbligatorie.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        CustomerDAO dao = new CustomerDAO();

        try {
            Customer cliente = dao.login(email.trim(), password.trim());

            if (cliente != null) {
                HttpSession session = request.getSession();
                session.setAttribute("utente", cliente);
                session.setAttribute("id_cliente", cliente.getIdCliente());

                // 🔄 Merge carrello anonimo in DB
                List<CarrelloItem> carrelloSessione = (List<CarrelloItem>) session.getAttribute("carrello");
                if (carrelloSessione != null && !carrelloSessione.isEmpty()) {
                    CarrelloItemDAO carrelloDAO = new CarrelloItemDAO();
                    for (CarrelloItem item : carrelloSessione) {
                        carrelloDAO.aggiungiAlCarrello(
                                cliente.getIdCliente(),
                                item.getTitolo(),
                                item.getChiaveGioco(),
                                item.getQuantita()
                        );
                    }
                    session.removeAttribute("carrello"); // 🧹 Pulisci il carrello dalla sessione
                }

                // Controllo se è admin
                if (email.equalsIgnoreCase("admin@videogiochi.it")) {
                    session.setAttribute("isAdmin", true);
                    response.sendRedirect("admin-dashboard.jsp");
                } else {
                    session.setAttribute("isAdmin", false);
                    response.sendRedirect("index.jsp");
                }

            } else {
                request.setAttribute("erroreLogin", "Email o password errati.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("erroreLogin", "Errore del server.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}