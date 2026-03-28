package cs.khpi.kn223a.webjava_lab14_nys.servlets;

import cs.khpi.kn223a.webjava_lab14_nys.entity.Employee;
import cs.khpi.kn223a.webjava_lab14_nys.entity.EmployeeList;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/empl_details")
public class ShowDetailsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        //Take index of Employee from request parameter
        String emplIdStr = request.getParameter("empl_id");
        if (emplIdStr!=null) {
            int emplId= Integer.parseInt(emplIdStr);
            Employee emplForShow = EmployeeList.getInstance().get(emplId-1);
            request.setAttribute("empl",emplForShow);
            String path = "/tablepages/employee_details.jsp";
            ServletContext servletContext = getServletContext();
            RequestDispatcher requestDispatcher = servletContext.getRequestDispatcher(path);
            requestDispatcher.forward(request, response);
        } else {
            //return to previous
            String path = request.getContextPath()+"/show_main";
            ServletContext servletContext = getServletContext();
            RequestDispatcher requestDispatcher = servletContext.getRequestDispatcher(path);
            requestDispatcher.forward(request, response);
        }
    }
}

