package servlet;

import dao.BookDAO;
import dao.CartDAO;
import model.Book;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/Cart")
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookDAO bookDAO;
    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        bookDAO = new BookDAO(); // Initialize the BookDAO object
        cartDAO = new CartDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.setContentType("application/json");
        HttpSession session = request.getSession();
        
        // Retrieve the cart from session or create a new one if it doesn't exist
        @SuppressWarnings("unchecked")
        Map<Integer, Integer> cart = (Map<Integer, Integer>) session.getAttribute("cart");
        if (cart == null) {
            cart = new HashMap<>();
            session.setAttribute("cart", cart);
        }

        String action = request.getParameter("action");

        if (action == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "{\"error\": \"Action parameter is missing\"}");
            return;
        }

        try {
            switch (action) {
                case "add":
                    addBookToCart(request, response, cart);
                    break;
                case "remove":
                    removeBookFromCart(request, response, cart);
                    break;
                case "clear":
                    clearCart(request, response, cart);
                    break;
                case "update":
                    updateCart(request, response, cart);
                    break;
                default:
                    response.sendError(HttpServletResponse.SC_BAD_REQUEST, "{\"error\": \"Invalid action\"}");
            }
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "{\"error\": \"Server encountered an error\"}");
            e.printStackTrace();
        }
    }

    // Add book to cart
    private void addBookToCart(HttpServletRequest request, HttpServletResponse response, Map<Integer, Integer> cart) throws IOException {
        try {
            // Get parameters from request
            int bookId = Integer.parseInt(request.getParameter("book_id"));
            String title = request.getParameter("title");
            double price = Double.parseDouble(request.getParameter("price"));

            // Fetch the book from the database using BookDAO
            Book book = bookDAO.getBookById(bookId);

            if (book != null) {
                // Update the cart map
                cart.put(bookId, cart.getOrDefault(bookId, 0) + 1);

                // Persist the cart data using CartDAO (Ensure addCartBook method is implemented correctly)
                boolean isAdded = CartDAO.addCartBook(book);
                if (isAdded) {
                    // Success response
                    String jsonResponse = "{\"status\": \"success\", \"message\": \"Book added to cart successfully\"}";
                    response.getWriter().write(jsonResponse);
                } else {
                    // Error response for failed insertion into cart
                    String errorResponse = "{\"error\": \"Failed to add book to cart\"}";
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, errorResponse);
                }
            } else {
                // Error if the book is not found
                String errorResponse = "{\"error\": \"Book not found\"}";
                response.sendError(HttpServletResponse.SC_NOT_FOUND, errorResponse);
            }
        } catch (NumberFormatException e) {
            // Handle invalid number format for bookId or price
            String errorResponse = "{\"error\": \"Invalid book ID or price\"}";
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, errorResponse);
        }
    }

    private void removeBookFromCart(HttpServletRequest request, HttpServletResponse response, Map<Integer, Integer> cart) throws IOException {
        String bookIdParam = request.getParameter("book_id");

        if (bookIdParam == null || bookIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "{\"error\": \"Book ID is missing\"}");
            return;
        }

        try {
            int bookId = Integer.parseInt(bookIdParam);

            if (cart.containsKey(bookId)) {
                CartDAO.deleteBook(bookId);
                cart.remove(bookId);
                response.getWriter().write("{\"status\":\"removed\", \"bookId\": " + bookId + "}");
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "{\"error\": \"Book not in cart\"}");
            }
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "{\"error\": \"Invalid book ID format\"}");
        }
    }


    // Update quantities in cart
    private void updateCart(HttpServletRequest request, HttpServletResponse response, Map<Integer, Integer> cart) throws IOException {
        try {
            for (String paramName : request.getParameterMap().keySet()) {
                if (paramName.startsWith("quantity_")) {
                    int bookId = Integer.parseInt(paramName.substring(9));
                    int quantity = Integer.parseInt(request.getParameter(paramName));

                    if (quantity > 0) {
                        cart.put(bookId, quantity);  // Update quantity
                    } else {
                        cart.remove(bookId);  // Remove item if quantity is 0 or negative
                    }
                }
            }
            response.getWriter().write("{\"status\":\"updated\"}");
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "{\"error\": \"Invalid quantity\"}");
        }
    }

    // Clear all items from cart
    private void clearCart(HttpServletRequest request, HttpServletResponse response, Map<Integer, Integer> cart) throws IOException {
        cart.clear();
        response.getWriter().write("{\"status\":\"cleared\"}");
    }
}
