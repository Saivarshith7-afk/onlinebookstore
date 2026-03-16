package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import dao.BookDAO;
import model.Book;

@WebServlet("/AddBookServlet")
public class AddBookServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get book details from the form
        String title = request.getParameter("title");
        String author = request.getParameter("author");
        double price = Double.parseDouble(request.getParameter("price"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        
        // Create a new Book object and add it to the database
        Book book = new Book(0, title, author, price, stock);
        BookDAO.addBook(book);  // Add the book to the database
        
        // Fetch the updated list of books
        List<Book> bookList = BookDAO.getAllBooks();
        
        // Set the updated book list as a request attribute
        request.setAttribute("bookList", bookList);
        
        // Forward the request to home.jsp
        RequestDispatcher dispatcher = request.getRequestDispatcher("home.jsp");
        dispatcher.forward(request, response); // Forward the request to display the updated books
    }
}
