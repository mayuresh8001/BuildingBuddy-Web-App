package Controller;

import implementation.MaterialImpl;
import myProject.Material;
import myProject.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/MaterialServlet")
public class MaterialServlet extends HttpServlet {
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
        if ("add".equals(action)) {
            String name = request.getParameter("name");
            String unit = request.getParameter("unit");

            Material material = new Material();
            material.setName(name);
            material.setUnit(unit);

            materialImpl.addMaterial(material);
        }

        List<Material> materials = materialImpl.getAllMaterials();
        request.setAttribute("materials", materials);
        request.getRequestDispatcher("material.jsp").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
