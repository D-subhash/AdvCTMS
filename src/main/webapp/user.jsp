
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>CTMS - User Login</title>

<style>

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #101827, #174b72);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-container {
    width: 380px;
    background: white;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 10px 35px rgba(0,0,0,0.3);
}

h2 {
    text-align: center;
    color: #173b60;
    margin-bottom: 10px;
}

.subtitle {
    text-align: center;
    color: #777;
    margin-bottom: 30px;
}

label {
    display: block;
    margin-bottom: 8px;
    font-weight: bold;
    color: #333;
}

input {
    width: 100%;
    padding: 12px;
    margin-bottom: 20px;
    border: 1px solid #ccc;
    border-radius: 7px;
    font-size: 15px;
}

button {
    width: 100%;
    padding: 13px;
    background: #1769aa;
    color: white;
    border: none;
    border-radius: 7px;
    font-size: 16px;
    cursor: pointer;
}

button:hover {
    background: #104c80;
}

.error {
    color: red;
    text-align: center;
    margin-bottom: 15px;
}

.back {
    text-align: center;
    margin-top: 20px;
}

a {
    color: #1769aa;
    text-decoration: none;
}

</style>

</head>

<body>

<div class="login-container">

    <h2>CTMS User Login</h2>

    <p class="subtitle">
        Welcome to Cricket Tournament Management System
    </p>

    <%
        String error = request.getParameter("error");

        if ("invalid".equals(error)) {
    %>
        <p class="error">Invalid Email or Password!</p>
    <%
        } else if ("database".equals(error)) {
    %>
        <p class="error">Database connection error!</p>
    <%
        }
    %>

    <form action="UserLoginServlet" method="post">

        <label>Email Address</label>

        <input type="email"
               name="email"
               placeholder="Enter your email"
               required>

        <label>Password</label>

        <input type="password"
               name="password"
               placeholder="Enter your password"
               required>

        <button type="submit">Login</button>

    </form>

    <div class="back">
        <a href="index.jsp">Back to Home</a>
    </div>

</div>

</body>
</html>
