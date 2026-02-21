package com.org;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ResetPasswordServlet")
public class ResetPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String passwords = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");
        HttpSession session = request.getSession();
        String email = (String) session.getAttribute("email");
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        if (email == null) {
            //out.println("<h3>Session expired. Start over.</h3>");
            response.setContentType("text/html");
		    PrintWriter pw = response.getWriter();
		    pw.println("<script type='text/javascript'>");
		    pw.println("alert('Session expired. Start over.! ');");
		    pw.println("window.location='ForgotPassword.jsp';");
		    pw.println("</script>");
            //return;
        }

        if (!passwords.equals(confirmPassword)) {
            //out.println("<h3>Passwords do not match!</h3><a href='ResetPassword.jsp'>Back</a>");
            response.setContentType("text/html");
		    PrintWriter pw = response.getWriter();
		    pw.println("<script type='text/javascript'>");
		    pw.println("alert('Passwords do not match! ! ');");
		    pw.println("window.location='ResetPassword.jsp';");
		    pw.println("</script>");
            
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/ProjectDB","root","sahil123");
			System.out.println("Connection Created");
			

            PreparedStatement ps = con.prepareStatement("UPDATE User1 SET Passwords=? WHERE email=?");
            ps.setString(1, passwords);
            ps.setString(2, email);

            int rows = ps.executeUpdate();
            ps.close();
            con.close();

            if (rows > 0) {
               // out.println("<h3>Password updated successfully!</h3><a href='Login.jsp'>Login</a>");
                response.setContentType("text/html");
    		    PrintWriter pw = response.getWriter();
    		    pw.println("<script type='text/javascript'>");
    		    pw.println("alert('Password updated successfully! ');");
    		    pw.println("window.location='Login.jsp';");
    		    pw.println("</script>");

            } else {
              //  out.println("<h3>Error updating password!</h3><a href='ResetPassword.jsp'>Back</a>");
                response.setContentType("text/html");
    		    PrintWriter pw = response.getWriter();
    		    pw.println("<script type='text/javascript'>");
    		    pw.println("alert('Error updating password ! ');");
    		    pw.println("window.location='ResetPassword.jsp';");
    		    pw.println("</script>");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        session.removeAttribute("email");
    }
}