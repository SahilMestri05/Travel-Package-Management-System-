package com.org;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/Admin_Add_Package")
@MultipartConfig(
	    fileSizeThreshold = 1024 * 1024 * 2,
	    maxFileSize = 1024 * 1024 * 10,   // must be >= 5MB
	    maxRequestSize = 1024 * 1024 * 50
	)
public class Admin_Add_Package extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        
        String package_name = req.getParameter("package_name");
        String duration = req.getParameter("duration");
        String hotel = req.getParameter("hotel");
       // int price = Integer.parseInt(req.getParameter("price"));

        // Destinations
        String[] destinationArr = req.getParameterValues("destination");
        String destination = destinationArr != null
                ? String.join(", ", destinationArr)
                : "";

        // Food
        String[] foodArr = req.getParameterValues("food");
        String foodStr = foodArr != null
                ? String.join(", ", foodArr)
                : "";

        // Activities
        String[] titles = req.getParameterValues("activity_title");
        String[] descs  = req.getParameterValues("activity_desc");

        StringBuilder activities = new StringBuilder();
        if (titles != null && descs != null) {
            for (int i = 0; i < titles.length; i++) {
                activities.append(titles[i])
                          .append(" : ")
                          .append(descs[i])
                          .append("\n");
            }
        }
        
        String priceStr = req.getParameter("price");

        int price = 0;
        if (priceStr != null && !priceStr.isEmpty()) {
            price = Integer.parseInt(priceStr);
        } else {
            System.out.println("Price is missing from form");
        }
       

     // ================= IMAGE UPLOAD =================
        Part imagePart = req.getPart("title_image");

        String imagePath = "";

        if (imagePart != null && imagePart.getSize() > 0) {

            long maxSize = 5L * 1024 * 1024;   // 5MB LIMIT (same as JSP)

            if (imagePart.getSize() > maxSize) {
                resp.setContentType("text/html");
                resp.getWriter().println(
                    "<script>alert('Image must be less than 5MB');history.back();</script>"
                );
                return;
            }

            // Unique filename (avoid overwrite)
            String fileName = System.currentTimeMillis() + "_" +
                    Paths.get(imagePart.getSubmittedFileName())
                         .getFileName()
                         .toString();

            String uploadDirPath = getServletContext().getRealPath("/uploads/packages");
            File uploadDir = new File(uploadDirPath);
            if (!uploadDir.exists()) uploadDir.mkdirs();

            String fullPath = uploadDirPath + File.separator + fileName;
            imagePart.write(fullPath);

            imagePath = "uploads/packages/" + fileName;
        }


        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root", "sahil123" );

            String sql =
                "INSERT INTO Package_Info " +
               "(Package_Name, Image_Path, Destinations, Duration, Hotel, Food, Activities, Price) " +
                "VALUES (?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, package_name);
            ps.setString(2, imagePath);
            ps.setString(3, destination);
            ps.setString(4, duration);
            ps.setString(5, hotel);
            ps.setString(6, foodStr);
            ps.setString(7, activities.toString());
            ps.setInt(8, price);

            ps.executeUpdate();

            ps.close();
            con.close();

            resp.setContentType("text/html");
            PrintWriter pw = resp.getWriter();
            pw.println("<script>alert('Package Added Successfully');");
            pw.println("window.location='Admin_PackageListServlet';</script>");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Error: " + e.getMessage());
        }
    }
}
