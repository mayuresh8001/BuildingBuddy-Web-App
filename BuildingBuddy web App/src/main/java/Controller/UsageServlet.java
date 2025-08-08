package Controller;

import implementation.ProjectImpl;
import implementation.MaterialImpl;
import implementation.UsageLogImpl;
import implementation.StockImpl;
import myProject.User;
import myProject.Project;
import myProject.Material;
import myProject.UsageLog;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;
import java.util.*;

@WebServlet("/UsageLogServlet")
public class UsageServlet extends HttpServlet {
    UsageLogImpl usageLogImpl = new UsageLogImpl();
    ProjectImpl projectImpl = new ProjectImpl();
    MaterialImpl materialImpl = new MaterialImpl();
    StockImpl stockImpl = new StockImpl();  // ✅ Needed for fetching remaining stock

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");

        // ✅ Log material usage if form was submitted
        if ("log".equals(action)) {
            int projectId = Integer.parseInt(request.getParameter("projectId"));
            int materialId = Integer.parseInt(request.getParameter("materialId"));
            double usedQuantity = Double.parseDouble(request.getParameter("usedQuantity"));

            UsageLog usage = new UsageLog();
            usage.setProjectId(projectId);
            usage.setMaterialId(materialId);
            usage.setUsedQuantity(usedQuantity);
            usage.setUsedDate(new Date(System.currentTimeMillis()));

            usageLogImpl.logUsage(usage);  // ✅ Also updates stock table
        }

        // ✅ Load projects for current user
        List<Project> projects = projectImpl.getProjectsByUser(user.getUserId());

        // ✅ Load all materials
        List<Material> materials = materialImpl.getAllMaterials();

        // ✅ Load usage logs for first project (can be improved to be dynamic)
        List<UsageLog> usageLogs = new ArrayList<>();
        if (!projects.isEmpty()) {
            usageLogs = usageLogImpl.getUsageByProject(projects.get(0).getProjectId());
        }

        // ✅ NEW: Remaining stock map
        Map<String, Double> remainingStockMap = new HashMap<>();
        for (UsageLog log : usageLogs) {
            double remainingQty = stockImpl.getRemainingStock(log.getProjectId(), log.getMaterialId());
            String key = log.getProjectId() + "-" + log.getMaterialId();
            remainingStockMap.put(key, remainingQty);
        }

        // ✅ Send everything to JSP
        request.setAttribute("projects", projects);
        request.setAttribute("materials", materials);
        request.setAttribute("usageLogs", usageLogs);
        request.setAttribute("remainingStockMap", remainingStockMap);

        request.getRequestDispatcher("usage.jsp").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
