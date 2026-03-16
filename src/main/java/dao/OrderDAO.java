package dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import model.Order;

public class OrderDAO {

    public static void placeOrder(Order order) {
        String query = "INSERT INTO orders (user_id, book_id, quantity, total_price, order_date) VALUES (?, ?, ?, ?, ?)";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, order.getUserId());
            ps.setInt(2, order.getBookId());
            ps.setInt(3, order.getQuantity());
            ps.setDouble(4, order.getTotalPrice());
            ps.setTimestamp(5, new Timestamp(System.currentTimeMillis())); // Set current timestamp

            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public static List<Order> getOrderHistory(int userId) {
        List<Order> orders = new ArrayList<>();
        String query = "SELECT * FROM orders WHERE user_id = ?";
        try (Connection con = Database.getConnection();
             PreparedStatement ps = con.prepareStatement(query)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                int orderId = rs.getInt("order_id");
                int bookId = rs.getInt("book_id");
                int quantity = rs.getInt("quantity");
                double totalPrice = rs.getDouble("total_price");
                Timestamp orderDate = rs.getTimestamp("order_date");

                orders.add(new Order(orderId, userId, bookId, quantity, totalPrice, orderDate));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

}
