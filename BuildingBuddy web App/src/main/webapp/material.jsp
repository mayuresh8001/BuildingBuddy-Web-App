<%@ page import="java.util.*, myProject.Material" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    myProject.User user = (myProject.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    List<Material> materials = (List<Material>) request.getAttribute("materials");
%>

<div class="container mt-5">
    <h2>Add New Material</h2>
    <form action="MaterialServlet" method="post" class="mb-5">
        <input type="hidden" name="action" value="add">
        <div class="mb-3">
            <label>Material Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Unit (kg, litre, piece...)</label>
            <input type="text" name="unit" class="form-control" required>
        </div>
        <button class="btn btn-primary">Add Material</button>
    </form>

    <h4>Available Materials</h4>
    <table class="table table-bordered">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Unit</th>
        </tr>
        <%
            if (materials != null) {
                for (Material m : materials) {
        %>
        <tr>
            <td><%= m.getMaterialId() %></td>
            <td><%= m.getName() %></td>
            <td><%= m.getUnit() %></td>
        </tr>
        <%      }
            }
        %>
    </table>
</div>

<%@ include file="footer.jsp" %>
