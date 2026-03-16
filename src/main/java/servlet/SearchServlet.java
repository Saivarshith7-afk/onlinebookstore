package servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.BookDAO;
import model.Book;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve search parameters from the request
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        String priceStr = request.getParameter("price");
        
        // Initialize price as null, parse if provided
        Double price = null;
        if (priceStr != null && !priceStr.isEmpty()) {
            try {
                price = Double.parseDouble(priceStr);
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid price format.");
            }
        }
        
        // Perform search using BookDAO
        List<Book> bookList = BookDAO.searchBooks(title, author, price);
        
        // Set attributes to pass results and error to the JSP
        request.setAttribute("books", bookList);
        if (request.getAttribute("error") == null && bookList.isEmpty()) {
            request.setAttribute("message", "No books found matching the criteria.");
        }
        
        // Forward to searchbook.jsp for displaying results
        request.getRequestDispatcher("search.jsp").forward(request, response);
    }
}
