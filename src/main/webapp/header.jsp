<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Roboto', sans-serif;
        }

        header {
            display: flex;
            flex-direction: column;
            align-items: center;
            background: linear-gradient(135deg, rgba(255, 255, 255, 0.1), rgba(0, 0, 0, 0.1));
            padding: 20px 0;
            width: 100%;
            backdrop-filter: blur(8px); /* Adds blur effect */
            position: relative; /* For positioning the login and register buttons absolutely */
        }

        header h1 {
            font-size: 2.5em;
            color: #333333;
            font-weight: 700;
            margin-bottom: 15px;
        }

        nav {
            display: flex;
            justify-content: center;
            gap: 30px;
        }

        nav a {
            color: #333333;
            text-decoration: none;
            font-size: 1.2em;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 5px;
            transition: background 0.3s ease, transform 0.3s ease;
        }

        nav a:hover {
            background: linear-gradient(135deg, #ff9a9e, #fad0c4);
            color: #ffffff;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        /* Container for login and register buttons */
        .auth-btns {
            position: absolute;
            top: 20px;
            right: 30px;
            display: flex;
            gap: 15px;
        }

        /* Login button style */
        .login-btn, .register-btn {
            padding: 12px 24px;
            background-color: #007bff;
            color: white;
            font-size: 1.2em;
            border-radius: 5px;
            text-decoration: none;
            transition: background-color 0.3s ease, transform 0.2s ease;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .login-btn:hover, .register-btn:hover {
            background-color: #0056b3;
            transform: translateY(-3px);
        }
    </style>
</head>
<body>
    <header>
        <h1>Online Bookstore</h1>
        <nav>
            <a href="home">Home</a>
            <a href="search.jsp">Search</a>
            <a href="orderHistory.jsp">your orders</a>
            <a href="cart.jsp">Shopping cart</a>
            <a href="bookManagement.jsp">books</a>
            <a href="addBook.jsp">Add Book</a>
        </nav>

        <!-- Container for Login and Register buttons -->
        <div class="auth-btns">
            <a href="login.jsp" class="login-btn">Login</a>
            <a href="register.jsp" class="register-btn">Register</a>
        </div>
    </header>
</body>
</html>
