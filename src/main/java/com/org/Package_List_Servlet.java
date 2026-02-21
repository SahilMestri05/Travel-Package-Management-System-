package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/packages")
public class Package_List_Servlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Package> packageList = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT * FROM Package_Info");

            while (rs.next()) {
                Package p = new Package();

                p.setPid(rs.getInt("P_id"));
                p.setPackage_Name(rs.getString("Package_Name"));
                p.setDestinations(rs.getString("Destinations"));
                p.setDuration(rs.getString("Duration"));
                p.setHotel(rs.getString("Hotel"));
                p.setFood(rs.getString("Food"));
                p.setActivities(rs.getString("Activities"));
                p.setPrice(rs.getInt("Price"));
                p.setImagePath(rs.getString("Image_Path"));

                packageList.add(p);
            }

            request.setAttribute("packages", packageList);
            request.getRequestDispatcher("Package.jsp").forward(request, response);
            System.out.println("Packages fetched: " + packageList.size());

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}