<%@ page import="java.util.*, myProject.UsageLog, myProject.Project, myProject.Material" %>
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
    List<UsageLog> usageLogs = (List<UsageLog>) request.getAttribute("usageLogs");
    Map<String, Double> remainingStockMap = (Map<String, Double>) request.getAttribute("remainingStockMap");
%>

<div class="container mt-5">
    <h2>Log Material Usage</h2>

    <form action="UsageLogServlet" method="post" class="mb-4">
        <input type="hidden" name="action" value="log">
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
            <label>Used Quantity</label>
            <input type="number" name="usedQuantity" step="0.01" class="form-control" required>
        </div>
        <button class="btn btn-primary">Log Usage</button>
    </form>

    <h4>Usage History</h4>
    <table class="table table-bordered">
        <tr>
            <th>Usage ID</th>
            <th>Project ID</th>
            <th>Material ID</th>
            <th>Used Quantity</th>
            <th>Remaining Quantity</th>
            <th>Date</th>
        </tr>
        <%
            if (usageLogs != null) {
                for (UsageLog log : usageLogs) {
                    String key = log.getProjectId() + "-" + log.getMaterialId();
                    double remainingQty = remainingStockMap != null ? remainingStockMap.getOrDefault(key, 0.0) : 0.0;
        %>
        <tr>
            <td><%= log.getUsageId() %></td>
            <td><%= log.getProjectId() %></td>
            <td><%= log.getMaterialId() %></td>
            <td><%= log.getUsedQuantity() %></td>
            <td><%= remainingQty %></td>
            <td><%= log.getUsedDate() %></td>
        </tr>
        <%
                }
            }
        %>
    </table>
</div>

<%@ include file="footer.jsp" %>
