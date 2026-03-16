package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.BookDAO;


@WebServlet("/deleteBook")
public class RemoveBookServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            // Get the bookId from the request parameter (sent from the JSP)
            int bookId = Integer.parseInt(request.getParameter("book_id"));
            
            // Initialize BookDAO and attempt to delete the book
            BookDAO bookDAO = new BookDAO();
            boolean isDeleted = bookDAO.deleteBook(bookId);
            
            if (isDeleted) {
                // If the book is deleted, redirect to the book management page
                response.sendRedirect("bookManagement.jsp");
            } else {
                // If deletion failed, show error message (could be added to a request attribute)
                request.setAttribute("errorMessage", "Book not found or could not be deleted.");
                request.getRequestDispatcher("bookManagement.jsp").forward(request, response);
            }
        } catch (NumberFormatException e) {
            // Handle invalid bookId or other parsing errors
            request.setAttribute("errorMessage", "Invalid book ID.");
            request.getRequestDispatcher("bookManagement.jsp").forward(request, response);
        } catch (Exception e) {
            // Log and handle any other exceptions
            e.printStackTrace();
            request.setAttribute("errorMessage", "An error occurred while deleting the book.");
            request.getRequestDispatcher("bookManagement.jsp").forward(request, response);
        }
    }
}
