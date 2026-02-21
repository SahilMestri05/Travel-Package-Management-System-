package com.org;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/VerifyOtpServlet")
public class VerifyOtpServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userOtp = request.getParameter("otp");
        HttpSession session = request.getSession();
        String sessionOtp = (String) session.getAttribute("otp");

        if (sessionOtp == null) {
            //response.getWriter().println("<h3>Session expired. Start over.</h3>");
            response.setContentType("text/html");
		    PrintWriter pw = response.getWriter();
		    pw.println("<script type='text/javascript'>");
		    pw.println("alert('Session expired. Start over !! ');");
		    pw.println("window.location='ForgotPassword.jsp';");
		    pw.println("</script>");
            //return;
        }

       
        if (userOtp != null && userOtp.equals(sessionOtp)) {
            session.removeAttribute("otp"); 
            response.sendRedirect("ResetPassword.jsp");
        } else {
        	//response.setContentType("text/html");
            //response.getWriter().println("<h3>Invalid OTP!</h3><a href='verifyOtp.jsp'>Back</a>");
            response.setContentType("text/html");
		    PrintWriter pw = response.getWriter();
		    pw.println("<script type='text/javascript'>");
		    pw.println("alert('Invalid OTP !! ');");
		    pw.println("window.location='verifyOtp.jsp';");
		    pw.println("</script>");
        }
    }
}
