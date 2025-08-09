package controller;

import java.io.IOException;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Videogame;
import model.VideogameDAO;

//fatto bene

@WebServlet("/videogioco")
public class MostraGioco extends HttpServlet {
    private VideogameDAO dao;

    @Override
    public void init() {
        dao = new VideogameDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String titolo = request.getParameter("titolo");

        if (titolo == null || titolo.isBlank()) {
            response.sendRedirect("error.jsp");
            return;
        }

        Videogame gioco= dao.getGiocoPerTitolo(titolo);

        if (gioco == null) {
        response.sendRedirect("error.jsp");
        return;
        }

        request.setAttribute("videogioco", gioco);
        RequestDispatcher rd = request.getRequestDispatcher("videogioco.jsp");
        rd.forward(request, response);

    }


}

