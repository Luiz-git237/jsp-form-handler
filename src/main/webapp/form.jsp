
<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    request.setCharacterEncoding("UTF-8");

    String fullname = request.getParameter("fullname");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String age = request.getParameter("age");
    String gender = request.getParameter("gender");

    if (fullname == null || fullname.trim().isEmpty()
        || email == null || email.trim().isEmpty()
        || password == null || password.length() < 6
        || age == null || gender == null || gender.isEmpty()) {

        response.sendRedirect("index.html");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Registration Result</title>
    <meta charset="UTF-8">
</head>

<body>

    <h2>Registration Successful!</h2>

    <p>Full Name: <%= fullname %></p>
    <p>Email: <%= email %></p>
    <p>Age: <%= age %></p>
    <p>Gender: <%= gender %></p>

    <a href="index.html">Go Back</a>

</body>
</html>
