package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebFilter;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/Register_Servlet")
public class Register_Servlet extends HttpServlet {
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String first_name=req.getParameter("first_name");
		String last_name=req.getParameter("last_name");
		String email=req.getParameter("email");
		String phone = req.getParameter("phone");
		String password = req.getParameter("password");
		String Confirmpassword = req.getParameter("Confirmpassword");
		
		

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			try {
				Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
				System.out.println("Connection Created");
				
				String sql="insert into User1(first_name,last_name,email,phone,Passwords) Values(?,?,?,?,?)";
				

				if(password.equals(Confirmpassword)) {
					PreparedStatement ps= con.prepareStatement(sql);
					ps.setString(1,first_name );
					ps.setString(2,last_name );
					ps.setString(3, email);
					ps.setString(4,phone);
					ps.setString(5, password);
					ps.executeUpdate();
					ps.close();
					
					resp.setContentType("text/html");
				    PrintWriter pw = resp.getWriter();

				    pw.println("<script type='text/javascript'>");
				    pw.println("alert('Register SuccessFully  !!');");
				    pw.println("window.location='Login.jsp';");
				    pw.println("</script>");

				}
				else {
					resp.setContentType("text/html");
				    PrintWriter pw = resp.getWriter();

				    pw.println("<script type='text/javascript'>");
				    pw.println("alert('Confirm Your Password  !!');");
				    pw.println("window.location='Register.jsp';");
				    pw.println("</script>");

				}

			} catch (SQLException e) {
				resp.setContentType("text/html");
			    PrintWriter pw = resp.getWriter();

			    pw.println("<script type='text/javascript'>");
			    pw.println("alert('Duplicate Entry Not Allow  !!');");
			    pw.println("window.location='Register.jsp';");
			    pw.println("</script>");
				e.printStackTrace();	
			}
		} catch (ClassNotFoundException e) {

			 	resp.setContentType("text/html");
			    PrintWriter pw = resp.getWriter();

			    pw.println("<script type='text/javascript'>");
			    pw.println("alert('Error Occurred !!');");
			    pw.println("window.location='Register.jsp';");
			    pw.println("</script>");

			    e.printStackTrace();
		}
		
	}

}


