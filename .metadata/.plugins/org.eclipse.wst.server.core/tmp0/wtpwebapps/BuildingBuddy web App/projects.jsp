<%@ page import="java.util.*, myProject.Project" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ include file="header.jsp" %>

<%
    // Get user from session
    myProject.User user = (myProject.User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get project list from request attribute
    List<Project> projects = (List<Project>) request.getAttribute("projects");
%>

<div class="container mt-5">
    <h2 class="mb-4">Manage Your Projects</h2>

    <form action="ProjectServlet" method="post" class="mb-5">
        <input type="hidden" name="action" value="add">
        <div class="mb-3">
            <label>Project Name</label>
            <input type="text" name="projectName" class="form-control" required>
        </div>
        <div class="mb-3">
            <label>Location</label>
            <input type="text" name="location" class="form-control" required>
        </div>
        <button class="btn btn-primary">Add Project</button>
    </form>

    <h4>Existing Projects:</h4>
    <table class="table table-bordered">
        <tr>
            <th>ID</th>
            <th>Project Name</th>
            <th>Location</th>
        </tr>
        <%
            if (projects != null) {
                for (Project p : projects) {
        %>
        <tr>
            <td><%= p.getProjectId() %></td>
            <td><%= p.getProjectName() %></td>
            <td><%= p.getLocation() %></td>
        </tr>
        <%      }
            }
        %>
    </table>
</div>

<%@ include file="footer.jsp" %>
