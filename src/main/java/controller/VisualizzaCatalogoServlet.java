package controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Videogame;
import model.VideogameDAO;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

//fatto bene

@WebServlet("/catalogo")
public class VisualizzaCatalogoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        VideogameDAO dao = new VideogameDAO();
        List<Videogame> giochi;
        try {
            giochi = dao.getTuttiIGiochi();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        request.setAttribute("giochi", giochi);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/catalogo.jsp");
        dispatcher.forward(request, response);
    }
}
