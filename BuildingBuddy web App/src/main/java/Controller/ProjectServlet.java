package Controller;

import myProject.Project;
import myProject.User;
import implementation.ProjectImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/ProjectServlet")
public class ProjectServlet extends HttpServlet {
    ProjectImpl projectImpl = new ProjectImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if ("add".equals(action)) {
            String name = request.getParameter("projectName");
            String location = request.getParameter("location");

            Project project = new Project();
            project.setUserId(user.getUserId());
            project.setProjectName(name);
            project.setLocation(location);

            projectImpl.addProject(project);
        }

        // Fetch updated list
        List<Project> projectList = projectImpl.getProjectsByUser(user.getUserId());
        request.setAttribute("projects", projectList);
        request.getRequestDispatcher("projects.jsp").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
