<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<h2 class="text-center mt-4">Register</h2>

<div class="container mt-3">
    <form action="RegisterServlet" method="post" class="w-50 mx-auto border p-4 rounded">
        <% if (request.getParameter("error") != null) { %>
            <p class="text-danger">Registration failed. Try another username.</p>
        <% } %>
        <% if (request.getParameter("success") != null) { %>
            <p class="text-success">Registration successful! Please log in.</p>
        <% } %>

        <div class="mb-3">
            <label>Username</label>
            <input type="text" name="username" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">Register</button>
        <p class="mt-3 text-center">Already have an account? <a href="login.jsp">Login</a></p>
    </form>
</div>

<%@ include file="footer.jsp" %>
