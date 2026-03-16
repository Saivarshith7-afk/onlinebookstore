<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.Order" %>
<%@ page import="java.util.List" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Your Order History</title>

    <!-- Add Google Fonts for a modern look -->
    <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500&display=swap" rel="stylesheet">

    <!-- Add CSS to style the page and table -->
    <style>
        body {
            font-family: 'Roboto', sans-serif;
            background-color: #f4f4f9;
            color: #333;
            margin: 0;
            padding: 0;
        }

        h1 {
            text-align: center;
            margin-top: 20px;
            color: #5C6BC0;
        }

        .container {
            width: 80%;
            margin: 30px auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        th, td {
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #5C6BC0;
            color: white;
            font-weight: bold;
        }

        td {
            border-bottom: 1px solid #ddd;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        tr:hover {
            background-color: #e3f2fd;
        }

        .empty-message {
            text-align: center;
            font-size: 18px;
            color: #777;
        }

        .back-button {
            display: block;
            width: 150px;
            margin: 30px auto;
            padding: 10px;
            background-color: #5C6BC0;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
            font-size: 16px;
        }

        .back-button:hover {
            background-color: #3f51b5;
        }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>
    <div class="container">
        <h1>Your Order History</h1>
        
        <%
            List<Order> orders = (List<Order>) request.getAttribute("orders");
            if (orders != null && !orders.isEmpty()) {
        %>
        
        <table>
            <tr>
                <th>Order ID</th>
                <th>Book ID</th>
                <th>Quantity</th>
                <th>Total Price</th>
                <th>Order Date</th>
            </tr>

            <% 
                for (Order order : orders) {
            %>
                <tr>
                    <td><%= order.getOrderId() %></td>
                    <td><%= order.getBookId() %></td>
                    <td><%= order.getQuantity() %></td>
                    <td><%= order.getTotalPrice() %></td>
                    <td><%= order.getOrderDate() %></td>
                </tr>
            <% 
                }
            %>
        </table>

        <% 
            } else {
        %>
            <p class="empty-message">You have no orders yet.</p>
        <% 
            }
        %>

        <!-- Back Button -->
        <a href="placeOrder.jsp" class="back-button">order</a>
    </div>
</body>
</html>
