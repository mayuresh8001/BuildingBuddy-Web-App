<%@ page import="java.util.*, myProject.Stock, myProject.Project, myProject.Material" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    myProject.User user = (myProject.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Project> projects = (List<Project>) request.getAttribute("projects");
    List<Material> materials = (List<Material>) request.getAttribute("materials");
    List<Stock> stockList = (List<Stock>) request.getAttribute("stockList");
%>

<div class="container mt-5">
    <h2>Assign Material to Project</h2>

    <form action="StockServlet" method="post" class="mb-4">
        <input type="hidden" name="action" value="assign">
        <div class="mb-3">
            <label>Select Project</label>
            <select name="projectId" class="form-select" required>
                <option value="">--Select--</option>
                <%
                    for (Project p : projects) {
                %>
                <option value="<%= p.getProjectId() %>"><%= p.getProjectName() %></option>
                <% } %>
            </select>
        </div>
        <div class="mb-3">
            <label>Select Material</label>
            <select name="materialId" class="form-select" required>
                <option value="">--Select--</option>
                <%
                    for (Material m : materials) {
                %>
                <option value="<%= m.getMaterialId() %>"><%= m.getName() %> (<%= m.getUnit() %>)</option>
                <% } %>
            </select>
        </div>
        <div class="mb-3">
            <label>Quantity</label>
            <input type="number" name="quantity" step="0.01" class="form-control" required>
        </div>
        <button class="btn btn-primary">Assign</button>
    </form>

    <h4>Project Stock Summary</h4>
    <table class="table table-bordered">
        <tr>
            <th>Stock ID</th>
            <th>Project ID</th>
            <th>Material ID</th>
            <th>Quantity</th>
        </tr>
        <%
            if (stockList != null) {
                for (Stock s : stockList) {
        %>
        <tr>
            <td><%= s.getStockId() %></td>
            <td><%= s.getProjectId() %></td>
            <td><%= s.getMaterialId() %></td>
            <td><%= s.getQuantity() %></td>
        </tr>
        <%  } } %>
    </table>
</div>

<%@ include file="footer.jsp" %>
