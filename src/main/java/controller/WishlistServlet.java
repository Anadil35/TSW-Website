package controller;

import model.WishlistItemDAO;
import model.WishlistItem;
import model.Videogame;
import model.VideogameDAO;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/WishlistServlet")
public class WishlistServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Integer idCliente = (Integer) session.getAttribute("id_cliente");

        if (idCliente == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        WishlistItemDAO wishlistDAO = new WishlistItemDAO();
        VideogameDAO videogameDAO = new VideogameDAO();

        List<WishlistItem> wishlistDb = wishlistDAO.getWishlistPerCliente(idCliente);
        List<Videogame> wishlistItems = new ArrayList<>();

        for (WishlistItem item : wishlistDb) {
            Videogame gioco = videogameDAO.getGiocoPerChiave(item.getChiaveGioco());
            if (gioco != null) {
                wishlistItems.add(gioco);
            }
        }

        request.setAttribute("wishlistItems", wishlistItems);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/wishlist.jsp");
        dispatcher.forward(request, response);
    }
}