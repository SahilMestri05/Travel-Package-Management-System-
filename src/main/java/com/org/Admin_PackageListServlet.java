package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/Admin_PackageListServlet")
public class Admin_PackageListServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
	
		ArrayList<Package> list= new ArrayList<>();
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
				System.out.println("Connection Created");
				
				String sql="SELECT * FROM Package_Info";
				
				PreparedStatement ps= con.prepareStatement(sql);
				ResultSet rs=ps.executeQuery();
				
				while(rs.next()) {
					Package p =new Package();
					p.setPid(rs.getInt("P_id"));
					p.setPackage_Name(rs.getString("Package_Name"));
					p.setDestinations(rs.getString("Destinations"));
					p.setDuration(rs.getString("Duration"));
					p.setHotel(rs.getString("Hotel"));
					p.setFood(rs.getString("Food"));
					p.setActivities(rs.getString("Activities"));
					p.setPrice(rs.getInt("Price"));
					
					list.add(p);
					
				}
				System.out.println("Packages Fetched Successfully !!"+list.size());
				con.close();
			} catch (SQLException e) {
				//System.out.println("Error Occured !!");
				// TODO Auto-generated catch block
				e.printStackTrace();
			}

		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		req.setAttribute("pkg", list);
	    RequestDispatcher rd = req.getRequestDispatcher("Admin_Manage_Package.jsp");
	  

	    rd.forward(req, resp);



	}
}	
