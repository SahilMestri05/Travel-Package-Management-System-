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
@WebServlet("/Admin_UserListServlet")
public class Admin_UserListServlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        ArrayList<User> list = new ArrayList<>();
        
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
				System.out.println("Connection Created");
				
				String sql="SELECT * FROM User1";
				PreparedStatement ps=con.prepareStatement(sql);
				ResultSet rs = ps.executeQuery();
				
				while(rs.next()) {
					User u =new User();
					u.setFirst_name(rs.getString("first_name"));
					u.setLast_name(rs.getString("last_name"));
					u.setU_id(rs.getInt("u_id"));
					u.setEmail(rs.getString("email"));
					u.setPhone(rs.getString("phone"));
					u.setPasswords(rs.getString("Passwords"));
					
					list.add(u);
				}
				System.out.println("Users Fetched  !!" +list.size());
				con.close();
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			
			
		    
		    
		} catch (ClassNotFoundException e) {
			System.out.println("error Occured !!");
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		req.setAttribute("users", list);
	    RequestDispatcher rd = req.getRequestDispatcher("Admin_Manage_users.jsp");
	    rd.forward(req, resp);


	}
	
}
