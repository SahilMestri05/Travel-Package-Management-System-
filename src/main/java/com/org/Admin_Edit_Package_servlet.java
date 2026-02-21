package com.org;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 1,
    maxFileSize = 1024 * 1024 * 10,
    maxRequestSize = 1024 * 1024 * 15
)
@WebServlet("/Admin_Edit_Package_servlet")
public class Admin_Edit_Package_servlet extends HttpServlet {

    // ===================== GET (LOAD EDIT PAGE) =====================
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int pid = Integer.parseInt(req.getParameter("pid"));

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM Package_Info WHERE P_id=?");
            ps.setInt(1, pid);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                req.setAttribute("pid", rs.getInt("P_id"));
                req.setAttribute("package_name", rs.getString("package_name"));
                req.setAttribute("duration", rs.getString("duration"));
                req.setAttribute("hotel", rs.getString("hotel"));
                req.setAttribute("food", rs.getString("food"));
                req.setAttribute("price", rs.getInt("price"));
                req.setAttribute("imagePath", rs.getString("Image_Path"));

                // Convert comma string → List
                req.setAttribute("destinationList",
                        Arrays.asList(rs.getString("destinations").split(",")));

                req.setAttribute("activityList",
                        Arrays.asList(rs.getString("activities").split(",")));
            }

            req.getRequestDispatcher("Admin_Edit_Package.jsp").forward(req, resp);
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ===================== POST (UPDATE DATA) =====================
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int pid = Integer.parseInt(req.getParameter("pid"));
        String packageName = req.getParameter("package_name");
        String duration = req.getParameter("duration");
        String hotel = req.getParameter("hotel");
        String price = req.getParameter("price");

        String[] destinations = req.getParameterValues("destination");
        String[] foods = req.getParameterValues("food");
        String[] activities = req.getParameterValues("activity_title");

        String destinationStr = String.join(",", destinations);
        String foodStr = (foods != null) ? String.join(",", foods) : "";
        String activityStr = String.join(",", activities);

     // ================= IMAGE UPLOAD =================
        String oldImage = req.getParameter("oldImage");
        String imagePath = oldImage;   // default keep old image

        Part filePart = req.getPart("newImage");

        if (filePart != null && filePart.getSize() > 0) {

            long maxSize = 5L * 1024 * 1024;   // 5MB

            if (filePart.getSize() > maxSize) {
                resp.setContentType("text/html");
                resp.getWriter().println(
                    "<script>alert('Image must be less than 5MB');history.back();</script>"
                );
                return;
            }

            String fileName = System.currentTimeMillis() + "_" +
                    new File(filePart.getSubmittedFileName()).getName();

            String uploadPath = getServletContext().getRealPath("/uploads/packages");
            File dir = new File(uploadPath);
            if (!dir.exists()) dir.mkdirs();

            filePart.write(uploadPath + File.separator + fileName);

            imagePath = "uploads/packages/" + fileName;
        }


        // ================= UPDATE DB =================
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");

            PreparedStatement ps = con.prepareStatement(
                "UPDATE Package_Info SET package_name=?, destinations=?, duration=?, hotel=?, food=?, activities=?, price=?, Image_Path=? WHERE P_id=?");

            ps.setString(1, packageName);
            ps.setString(2, destinationStr);
            ps.setString(3, duration);
            ps.setString(4, hotel);
            ps.setString(5, foodStr);
            ps.setString(6, activityStr);
            ps.setInt(7, Integer.parseInt(price));
            ps.setString(8, imagePath);
            ps.setInt(9, pid);

            ps.executeUpdate();
            con.close();

          //  resp.sendRedirect("Admin_Manage_Package.jsp");
            
            resp.setContentType("text/html");
		    PrintWriter pw = resp.getWriter();

		    pw.println("<script type='text/javascript'>");
		    pw.println("alert('Package Edited Successfully  !!');");
		    pw.println("window.location='Admin_PackageListServlet';");
		    pw.println("</script>");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
