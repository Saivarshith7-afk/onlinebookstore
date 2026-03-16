<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<jsp:include page="header.jsp" />
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Register - Online Bookstore</title>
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
            let firstName = document.getElementById("userId").value;
            let lastName = document.getElementById("userName").value;
            let email = document.getElementById("email").value;
            let password = document.getElementById("password").value;
            
            // Check if any field is empty
            if (userId === "" || userName === "" || email === "" || password === "") {
                alert("All fields are required.");
                return false; // Prevent form submission
            }

            // Additional email validation (optional)
            let emailPattern = /^[a-zA-Z0-9._-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,6}$/;
            if (!email.match(emailPattern)) {
                alert("Please enter a valid email address.");
                return false; // Prevent form submission
            }

            return true; // Allow form submission if everything is valid
        }
    </script>
</head>
<body>
<%@ include file="backButton.jsp" %>
    <div class="container">
        <h2>Create an Account</h2>
        <!-- Add onsubmit attribute to call validateForm before submission -->
        <form action="RegisterServlet" method="POST" onsubmit="return validateForm()">
            <label for="userId">user ID:</label>
            <input type="number" id="userId" name="userId" required>
            
            <label for="userName">user Name:</label>
            <input type="text" id="userName" name="userName" required>
            
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" required>
            
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            
            <button type="submit">Register</button>
        </form>

        <!-- Already have an account option -->
        <div class="already-account">
            <p>Already have an account? <a href="login.jsp">Login</a></p>
        </div>
    </div>
</body>
</html>
