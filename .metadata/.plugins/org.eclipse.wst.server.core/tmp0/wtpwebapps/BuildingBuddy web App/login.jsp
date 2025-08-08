<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<h2 class="text-center mt-4">Login</h2>

<div class="container mt-3">
    <form action="LoginServlet" method="post" class="w-50 mx-auto border p-4 rounded">
        <% if (request.getParameter("error") != null) { %>
            <p class="text-danger">Invalid username or password.</p>
        <% } %>

        <div class="mb-3">
            <label>Username</label>
            <input type="text" name="username" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-success w-100">Login</button>
        <p class="mt-3 text-center">Don't have an account? <a href="register.jsp">Register</a></p>
    </form>
</div>

<%@ include file="footer.jsp" %>
