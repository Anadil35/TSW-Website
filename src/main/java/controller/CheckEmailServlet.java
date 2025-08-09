package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.CustomerDAO;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/check-email")
public class CheckEmailServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String email = request.getParameter("email");
        boolean exists = false;

        try {
            CustomerDAO dao = new CustomerDAO();
            exists = dao.existsByEmail(email);
        } catch (SQLException e) {
            e.printStackTrace();
        }

        response.setContentType("application/json");
        response.getWriter().write("{\"exists\": " + exists + "}");
    }
}