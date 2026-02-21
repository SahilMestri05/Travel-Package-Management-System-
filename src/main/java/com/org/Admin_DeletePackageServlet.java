package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/Admin_DeletePackageServlet")
public class Admin_DeletePackageServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String pidStr = req.getParameter("pid");

        int pid;
        pid = Integer.parseInt(pidStr);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            try (Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");
                 PreparedStatement ps = con.prepareStatement(
                    "DELETE FROM Package_Info WHERE P_id = ?")) {

                ps.setInt(1, pid);
                ps.executeUpdate();

                System.out.println("Package deleted successfully. PID = " + pid);
                //resp.sendRedirect("Admin_Manage_Package.jsp");
                
                resp.setContentType("text/html");
			    PrintWriter pw = resp.getWriter();

			    pw.println("<script type='text/javascript'>");
			    pw.println("alert('Package Deleted SuccessFully  !!');");
			    pw.println("window.location='Admin_PackageListServlet';");
			    pw.println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("Admin_Manage_Package.jsp?error=server_error");
        }
    }
}
