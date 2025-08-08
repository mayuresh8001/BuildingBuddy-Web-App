package Controller;

import implementation.ProjectImpl;
import implementation.MaterialImpl;
import implementation.StockImpl;
import myProject.Stock;
import myProject.Project;
import myProject.Material;
import myProject.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/StockServlet")
public class StockServlet extends HttpServlet {
    StockImpl stockImpl = new StockImpl();
    ProjectImpl projectImpl = new ProjectImpl();
    MaterialImpl materialImpl = new MaterialImpl();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("assign".equals(action)) {
            int projectId = Integer.parseInt(request.getParameter("projectId"));
            int materialId = Integer.parseInt(request.getParameter("materialId"));
            double quantity = Double.parseDouble(request.getParameter("quantity"));

            Stock stock = new Stock();
            stock.setProjectId(projectId);
            stock.setMaterialId(materialId);
            stock.setQuantity(quantity);

            stockImpl.assignMaterialToProject(stock);
        }

        // Always load updated lists
        List<Project> projects = projectImpl.getProjectsByUser(user.getUserId());
        List<Material> materials = materialImpl.getAllMaterials();
        List<Stock> stockList = stockImpl.getStockByProject(projects.get(0).getProjectId()); // load for first project

        request.setAttribute("projects", projects);
        request.setAttribute("materials", materials);
        request.setAttribute("stockList", stockList);

        request.getRequestDispatcher("stock.jsp").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
