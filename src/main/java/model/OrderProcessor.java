package model;

import dao.OrderDAO;

public class OrderProcessor extends Thread {
    private Order order;

    // Constructor to initialize the order
    public OrderProcessor(Order order) {
        this.order = order;
    }

    @Override
    public void run() {
        // Simulate order processing (e.g., saving the order to the database)
        try {
            System.out.println("Processing order for User ID: " + order.getUserId() + "...");
            
            // Simulating a time-consuming task (e.g., inserting into database)
            Thread.sleep(3000); // This is just an example. Replace with actual database operation.

            // After the "processing", we simulate placing the order into the database
            OrderDAO.placeOrder(order);  // This calls the DAO method to save the order
            
            System.out.println("Order processed successfully for User ID: " + order.getUserId());
        } catch (InterruptedException e) {
            e.printStackTrace();
        }
    }
}
