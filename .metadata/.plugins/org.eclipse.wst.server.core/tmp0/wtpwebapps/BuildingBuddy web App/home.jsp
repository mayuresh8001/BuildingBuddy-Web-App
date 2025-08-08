<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    myProject.User user = (myProject.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<div class="hero">
    <div class="overlay">
        <h1>Welcome, <%= user.getUsername() %>!</h1>
        <p>Manage your construction materials and site activities efficiently.</p>

        <div class="mt-4">
            <a href="ProjectServlet" class="btn btn-primary m-2">Manage Projects</a>
            <a href="MaterialServlet" class="btn btn-success m-2">Add/View Materials</a>
            <a href="StockServlet" class="btn btn-warning m-2">Assign Stock</a>
            <a href="UsageLogServlet" class="btn btn-info m-2">Log Material Usage</a>
            
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
