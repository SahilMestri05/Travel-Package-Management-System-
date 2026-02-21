package com.org;

import java.io.IOException;
import java.time.LocalDate;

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
import javax.servlet.http.HttpSession;
@WebServlet("/Booking_Servlet")
public class Booking_Servlet extends HttpServlet {
	

	    @Override
	    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
	            throws ServletException, IOException {

	        HttpSession session = req.getSession(false);

	        if (session == null || session.getAttribute("user") == null) {
	            resp.sendRedirect("Login.jsp");
	            return;
	        }

	        String email = (String) session.getAttribute("user");   

	        String name = req.getParameter("name");
	        String phone = req.getParameter("phone");
	        String packageName = req.getParameter("package_name");
	        String date = req.getParameter("departure_date");
	        int persons = Integer.parseInt(req.getParameter("persons"));
	        int price = Integer.parseInt(req.getParameter("price"));


	        try {
	            Class.forName("com.mysql.cj.jdbc.Driver");

	            Connection con = DriverManager.getConnection(
	                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");

	            String sql = "INSERT INTO Package_booking(full_name,email,mobile_number,package_name,departure_date,number_of_travelers,price) VALUES(?,?,?,?,?,?,?)";

	            PreparedStatement ps = con.prepareStatement(sql);
	            ps.setString(1, name);
	            ps.setString(2, email);         
	            ps.setString(3, phone);
	            ps.setString(4, packageName);
	            ps.setString(5, date);
	            ps.setInt(6, persons);
	            ps.setInt(7, price );

	            ps.executeUpdate();

	            ps.close();
	            con.close();

	            resp.sendRedirect("UserProfile?success=1");

	        } catch (Exception e) {
	            e.printStackTrace();
	            resp.sendRedirect("Booking.jsp?error=1");
	        }
	    }
	}


