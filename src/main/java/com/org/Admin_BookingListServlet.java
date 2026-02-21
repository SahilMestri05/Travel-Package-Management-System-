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
@WebServlet("/Admin_BookingListServlet")
public class Admin_BookingListServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		ArrayList<Booking> list=new ArrayList<Booking>();
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
				System.out.println("Connection Created");
				
				String sql="SELECT * FROM Package_booking";
				PreparedStatement ps=con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery();
				
				while(rs.next()) {
					Booking b=new Booking();
					b.setBooking_id(rs.getInt("booking_id"));
					b.setFull_name(rs.getString("full_name"));
					b.setEmail(rs.getString("email"));
					b.setMobile_number(rs.getString("mobile_number"));
					b.setPackage_name(rs.getString("package_name"));
					b.setDeparture_date(rs.getString("departure_date"));
					b.setNumber_of_travelers(rs.getInt("number_of_travelers"));
					b.setPrice(rs.getInt("price"));
					
					
					list.add(b);
				}
				
				// Dashboard total of  Bookings,Packages,Users,Price

				//Bookings
				PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM Package_booking");
				ResultSet rs1 = ps1.executeQuery();
				if(rs1.next()){
				    req.setAttribute("totalBookings", rs1.getInt(1));
				}
				rs1.close();
				ps1.close();

				//  Users
				PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM User1");
				ResultSet rs2 = ps2.executeQuery();
				if(rs2.next()){
				    req.setAttribute("totalUsers", rs2.getInt(1));
				}
				rs2.close();
				ps2.close();

				//  price
				PreparedStatement ps3 = con.prepareStatement("SELECT IFNULL(SUM(price),0) FROM Package_booking");
				ResultSet rs3 = ps3.executeQuery();
				if(rs3.next()){
				    req.setAttribute("totalRevenue", rs3.getInt(1));
				}
				rs3.close();
				ps3.close();

				//  Packages
				PreparedStatement ps4 = con.prepareStatement("SELECT COUNT(*) FROM Package_Info");
				ResultSet rs4 = ps4.executeQuery();
				if(rs4.next()){
				    req.setAttribute("totalPackages", rs4.getInt(1));
				}
				rs4.close();
				ps4.close();

				
				System.out.println("Bookings are  Fetched  !!" +list.size());
				con.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		req.setAttribute("book", list);
	    RequestDispatcher rd = req.getRequestDispatcher("Admin_Page.jsp");
	    rd.forward(req, resp);


	}
}
