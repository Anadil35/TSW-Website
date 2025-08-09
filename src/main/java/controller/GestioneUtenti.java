package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.*;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/gestione-utenti")
public class GestioneUtenti extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CustomerDAO dao = new CustomerDAO();
        HttpSession session = request.getSession();
        Customer loggedUser = (Customer) session.getAttribute("utente");
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
        String action = request.getParameter("action");

        try {
            if ("deleteUser".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id_cliente"));
                dao.delete(id);
                response.sendRedirect("gestione-utenti");
                return;
            } else if ("editUser".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id_cliente"));
                if(Boolean.TRUE.equals(isAdmin)||(loggedUser!=null && loggedUser.getIdCliente()==id)) {
                    Customer utente = dao.findById(id);
                    request.setAttribute("utente", utente);

                    if (!Boolean.TRUE.equals(isAdmin)) {
                        // Recupera gli ordini dell'utente e li passa al JSP
                        OrdineDAO ordineDAO = new OrdineDAO();
                        List<Ordine> ordiniUtente = ordineDAO.getOrdiniByClienteId(id);
                        request.setAttribute("ordiniUtente", ordiniUtente);
                    }

                    RequestDispatcher rd = Boolean.TRUE.equals(isAdmin)?request.getRequestDispatcher("modifica-utente.jsp")
                            : request.getRequestDispatcher("utente.jsp");
                    rd.forward(request, response);
                    return;
                }else{
                    response.sendRedirect("Accesso non autorizzato", HttpServletResponse.SC_FORBIDDEN);
                    return;
                }
            }


            // altrimenti solo mostra la lista
            if (Boolean.TRUE.equals(isAdmin)) {
                List<Customer> utenti = dao.getCustomers();
                request.setAttribute("utenti", utenti);
                RequestDispatcher dispatcher = request.getRequestDispatcher("gestione-utenti.jsp");
                dispatcher.forward(request, response);
            }else if (loggedUser!=null) {// Caso utente normale che accede a utente.jsp
                OrdineDAO ordineDAO = new OrdineDAO();
                List<Ordine> ordiniUtente = ordineDAO.getOrdiniByClienteId(loggedUser.getIdCliente());
                request.setAttribute("ordiniUtente", ordiniUtente);
                request.setAttribute("utente", loggedUser);

                RequestDispatcher rd = request.getRequestDispatcher("utente.jsp");
                rd.forward(request, response);

            }else{
                response.sendRedirect("Accesso non autorizzato", HttpServletResponse.SC_FORBIDDEN);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }

    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        CustomerDAO dao = new CustomerDAO();
        HttpSession session = request.getSession();
        Customer loggedUser = (Customer) session.getAttribute("utente");
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");

        try {
            if ("addUser".equals(action)) {
                Customer c = new Customer();
                c.setNome(request.getParameter("nome"));
                c.setCognome(request.getParameter("cognome"));
                c.setIndirizzo(request.getParameter("indirizzo"));
                c.setEmail(request.getParameter("email"));

                // Hash della password prima di salvare
                String password = request.getParameter("password");
                String hashedPassword = PasswordUtil.hashPassword(password);
                c.setPassword(hashedPassword);

                dao.insert(c);
                response.sendRedirect("gestione-utenti");

            } else if ("updateUser".equals(action)) {
                int id = Integer.parseInt(request.getParameter("id_cliente"));
                Customer c = dao.findById(id);
                if (c != null && (Boolean.TRUE.equals(isAdmin)||(loggedUser!=null && loggedUser.getIdCliente()==id))) {
                    c.setNome(request.getParameter("nome"));
                    c.setCognome(request.getParameter("cognome"));
                    c.setIndirizzo(request.getParameter("indirizzo"));
                    c.setEmail(request.getParameter("email"));

                    String password = request.getParameter("password");
                    if (password != null && !password.trim().isEmpty()) {
                        // Se l'admin cambia la password, hashala
                        String hashedPassword = PasswordUtil.hashPassword(password);
                        c.setPassword(hashedPassword);
                    }

                    dao.update(c);

                    if (!Boolean.TRUE.equals(isAdmin)) {
                        session.setAttribute("utente", c);
                        response.sendRedirect("utente.jsp?modificaSuccesso=true");
                        return;
                    }


                    response.sendRedirect("gestione-utenti");
                } else {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Non autorizzato");
                }
            }else{
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Azione non valida");
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
