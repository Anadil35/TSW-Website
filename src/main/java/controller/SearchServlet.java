package controller;

import com.google.gson.Gson;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Videogame;
import model.VideogameDAO;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;


@WebServlet("/searchServlet")
public class SearchServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String query = request.getParameter("query");
        List<Videogame> risultati;
        try {
            risultati = VideogameDAO.cercaPerTitolo(query);
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        Gson gson = new Gson();
        String json = gson.toJson(risultati);  // converte List<Videogame> in JSON

        response.getWriter().write(json);
    }
}

