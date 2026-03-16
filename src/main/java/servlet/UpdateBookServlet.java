package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.BookDAO;
import model.Book;

@WebServlet("/UpdateBookServlet")
public class UpdateBookServlet extends HttpServlet {
	 protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		    String title = request.getParameter("title");
	        String author = request.getParameter("author");
	        double price = Double.parseDouble(request.getParameter("price"));
	        int stock = Integer.parseInt(request.getParameter("stock"));
	        int bookId = Integer.parseInt(request.getParameter("book_id"));

	        // Create a Book object with the updated details
	        Book book = new Book(bookId, title, author, price, stock);

	        // Call the update method from BookDAO
	        boolean isUpdated = BookDAO.updateBook(book);
	        if (isUpdated) {
	            response.sendRedirect("bookManagement.jsp"); // Redirect after success
	        } else {
	            request.setAttribute("errorMessage", "Failed to update the book.");
	            request.getRequestDispatcher("updatebook.jsp").forward(request, response);
	        }
	    }
}

