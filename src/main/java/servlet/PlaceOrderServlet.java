package servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.OrderDAO;
import model.Order;
import model.OrderProcessor;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve order details from the form
        int userId = Integer.parseInt(request.getParameter("user_id"));
        int bookId = Integer.parseInt(request.getParameter("book_id"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));
        double totalPrice = Double.parseDouble(request.getParameter("total_price"));

        // Create the Order object with orderDate as null (will be set by DAO)
        Order order = new Order(0, userId, bookId, quantity, totalPrice, null);

        // Start the OrderProcessor thread to process the order
        OrderProcessor orderProcessor = new OrderProcessor(order);
        orderProcessor.start(); // Runs in the background

        // Redirect to order confirmation page
        response.sendRedirect("orderConfirmation.jsp");
    }
}
