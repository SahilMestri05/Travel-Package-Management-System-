package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/viewPackage")
public class ViewPackageServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	    String idStr = req.getParameter("id");

        if (idStr == null || idStr.isEmpty()) {
            resp.sendRedirect("packages"); 
            return;
        }
        int id = Integer.parseInt(idStr);
		Package pkg= null;
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
				System.out.println("Connection Created");
				
				String sql = "SELECT * FROM Package_Info WHERE P_id=?";
				PreparedStatement ps =con.prepareStatement(sql);
				ps.setInt(1, id);
				
				ResultSet rs = ps.executeQuery();
				if (rs.next()) {
		                pkg = new Package();
		                pkg.setPid(rs.getInt("P_id"));
		                pkg.setPackage_Name(rs.getString("Package_Name"));
		                pkg.setDestinations(rs.getString("Destinations"));
		                pkg.setDuration(rs.getString("Duration"));
		                pkg.setHotel(rs.getString("Hotel"));
		                pkg.setFood(rs.getString("Food"));
		                pkg.setActivities(rs.getString("Activities"));
		                pkg.setPrice(rs.getInt("Price"));
		                pkg.setImagePath(rs.getString("Image_Path"));
		            }

				con.close();
				System.out.println("ID FROM URL = " + idStr);

			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		 req.setAttribute("package", pkg);
	     req.getRequestDispatcher("ViewPackage.jsp").forward(req, resp);
	     

	}
}
