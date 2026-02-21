package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/Admin_DeleteBookingServlet")
public class Admin_DeleteBookingServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		//Admin_Delete User servlet 
		
		String booking_idStr = req.getParameter("booking_id");		
	    int booking_id = Integer.parseInt(booking_idStr);
		
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
				System.out.println("Connection Created");
				
				String sql="DELETE FROM Package_booking Where  booking_id=?";
				PreparedStatement ps =con.prepareStatement(sql);
				ps.setInt(1, booking_id);
				ps.executeUpdate();
				
				//resp.sendRedirect("Admin_Manage_users.jsp");
				System.out.println("Deleted Successfully !!");
				
				resp.setContentType("text/html");
			    PrintWriter pw = resp.getWriter();

			    pw.println("<script type='text/javascript'>");
			    pw.println("alert('Booking Deleted SuccessFully  !!');");
			    pw.println("window.location='Admin_BookingListServlet';");
			    pw.println("</script>");
				
			} catch (SQLException e) {
				
				System.out.println("Error Occured !!");
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

	}
}
