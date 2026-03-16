package servlet;

import dao.CartDAO;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

public class RemoveFromCartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String bookIdParam = request.getParameter("book_id");
        if (bookIdParam != null && !bookIdParam.isBlank()) {
            try {
                int bookId = Integer.parseInt(bookIdParam);
                CartDAO.deleteBook(bookId);
            } catch (NumberFormatException ignored) {
                // ignore invalid id and just redirect back to cart
            }
        }
        response.sendRedirect("cart.jsp");
    }
}
