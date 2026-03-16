<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Place Order</title>
    <style>
        body { font-family: Arial, sans-serif; }
        .container { max-width: 400px; margin: auto; padding: 20px; border: 1px solid #ddd; border-radius: 8px; }
        h1 { text-align: center; color: #007bff; }
        label { display: block; margin: 10px 0 5px; }
        input, button { width: 100%; padding: 10px; margin: 5px 0; }
        button { background-color: #007bff; color: white; border: none; cursor: pointer; }
        button:hover { background-color: #0056b3; }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>
    <div class="container">
        <h1>Place Order</h1>
        <form action="OrderServlet" method="POST">
            <label for="userId">User ID:</label>
            <input type="text" id="userId" name="userId" value="${sessionScope.userId}" readonly />

            <label for="bookId">Book ID:</label>
            <input type="text" id="bookId" name="bookId" value="${param.bookId}" readonly />

            <label for="title">Book Title:</label>
            <input type="text" id="title" name="title" value="${param.title}" readonly />

            <label for="quantity">Quantity:</label>
            <input type="text" id="quantity" name="quantity" value="${param.quantity}" readonly />

            <label for="totalPrice">Total Price:</label>
            <input type="text" id="totalPrice" name="totalPrice" value="${param.quantity * param.price}" readonly />

            <button type="submit">Place Order</button>
        </form>
        <form action="OrderHistoryServlet" method="GET">
            <button type="submit">Order History</button>
        </form>
    </div>
</body>
</html>
