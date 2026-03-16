<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Online Bookstore</title>
    <style>
        .container {
            width: 300px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        label {
            font-weight: bold;
            margin-top: 10px;
        }
        input {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            margin-bottom: 15px;
            border-radius: 4px;
            border: 1px solid #ccc;
        }
        button {
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: white;
            font-size: 16px;
            border: none;
            border-radius: 4px;
        }
        button:hover {
            background-color: #0056b3;
        }
        .already-account {
            text-align: center;
            margin-top: 15px;
        }
        .already-account a {
            text-decoration: none;
            color: #007bff;
        }
        .already-account a:hover {
            text-decoration: underline;
        }
    </style>
    <script>
        // JavaScript function to validate form fields
        function validateForm() {
            let username = document.getElementById("username").value;
            let password = document.getElementById("password").value;

            // Check if username or password is empty
            if (username === "" || password === "") {
                alert("Username and password are required.");
                return false; // Prevent form submission
            }

            return true; // Allow form submission
        }
    </script>
</head>
<body>
    <div class="container">
        <h2>Login to Your Account</h2>
        <!-- Add onsubmit attribute to call validateForm before submission -->
        <form action="LoginServlet" method="POST" onsubmit="return validateForm()">
            <label for="username">Username :</label>
            <input type="text" id="username" name="username" required>
            
            <label for="password">Password :</label>
            <input type="password" id="password" name="password" required>
            
            <button type="submit">Login</button>
        </form>

        <!-- Already have an account option -->
        <div class="already-account">
            <p>Don't have an account? <a href="register.jsp">Sign Up</a></p>
        </div>
    </div>
</body>
</html>
