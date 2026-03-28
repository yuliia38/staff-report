package cs.khpi.kn223a.webjava_lab14_nys.servlets;
import cs.khpi.kn223a.webjava_lab14_nys.entity.Employee;
import cs.khpi.kn223a.webjava_lab14_nys.entity.EmployeeList;

import java.io.*;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet("/show_table_jstl")
public class ShowTableJSTLServlet extends HttpServlet {

    public void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException, ServletException {
        List<Employee> employees = EmployeeList.getInstance();
        req.setAttribute("mylist", employees);
        RequestDispatcher rd = req.getRequestDispatcher("/tablepages/table_jstl.jsp");
        rd.forward(req, res);
    }

    public void destroy() {
    }
}