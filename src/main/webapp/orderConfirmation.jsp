<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmation</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-color: #f9fafb;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }
        .container {
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            padding: 30px;
            text-align: center;
            width: 80%;
            max-width: 600px;
        }
        h1 {
            color: #4CAF50;
            font-size: 2.5em;
            margin-bottom: 20px;
        }
        p {
            font-size: 1.2em;
            margin-bottom: 30px;
            color: #555;
        }
        a {
            text-decoration: none;
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border-radius: 5px;
            font-size: 1.1em;
            transition: background-color 0.3s;
        }
        a:hover {
            background-color: #45a049;
        }
        .icon {
            font-size: 80px;
            color: #4CAF50;
            margin-bottom: 20px;
        }
        .thank-you-message {
            font-size: 1.4em;
            color: #4CAF50;
            margin-top: 20px;
        }
    </style>
</head>
<body>
<%@ include file="backButton.jsp" %>

    <div class="container">
        <!-- Success Icon -->
        <div class="icon">✔️</div>
        
        <!-- Confirmation Message -->
        <h1>Order Confirmed!</h1>
        <p>Thank you for your purchase. Your order has been successfully placed, and a confirmation email will be sent shortly.</p>
        
        <!-- Navigation to Home -->
        <a href="home.jsp">Go to Home</a>
        
        <!-- Optional Thank You message -->
        <div class="thank-you-message">
            We appreciate your business!
        </div>
    </div>

</body>
</html>
