package com.org;

import java.io.IOException;
import java.io.PrintWriter;
import java.util.Properties;
import java.util.Random;

import jakarta.activation.CommandMap;
import jakarta.activation.MailcapCommandMap;
import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/SendOtpServlet")
public class SendOtpServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        if (email == null || email.isEmpty()) {
            response.getWriter().println("<h3>Please enter a valid email!</h3>");
            return;
        }

        
        Random random = new Random();
        int otp = 100000 + random.nextInt(900000);

        
        HttpSession session = request.getSession();
        session.setAttribute("otp", String.valueOf(otp));
        session.setAttribute("email", email);

        try {
           
            MailcapCommandMap mc = new MailcapCommandMap();
            mc.addMailcap("text/html;; x-java-content-handler=com.sun.activation.registries.text_html");
            mc.addMailcap("text/xml;; x-java-content-handler=com.sun.activation.registries.text_xml");
            mc.addMailcap("text/plain;; x-java-content-handler=com.sun.activation.registries.text_plain");
            mc.addMailcap("multipart/*;; x-java-content-handler=com.sun.activation.registries.multipart_mixed");
            mc.addMailcap("message/rfc822;; x-java-content-handler=com.sun.activation.registries.message_rfc822");
            CommandMap.setDefaultCommandMap(mc);

            
            Properties props = new Properties();
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");

            Session mailSession = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication("tripzotours8@gmail.com", "aqdvaqjfpolwtdvl");
                }
            });

            Message msg = new MimeMessage(mailSession);
            msg.setFrom(new InternetAddress("tripzotours8@gmail.com"));
            msg.setRecipient(Message.RecipientType.TO, new InternetAddress(email));
            msg.setSubject("Your OTP for Password Reset");
            msg.setText("Your OTP is: " + otp);

           
            Transport.send(msg);
           // response.setContentType("text/html");
            //response.getWriter().println("<h3>OTP sent to your email: " + email + "</h3>");
            //response.getWriter().println("<a href='verifyOtp.jsp'>Verify OTP</a>");
            
            response.setContentType("text/html");
		    PrintWriter pw = response.getWriter();
		    pw.println("<script type='text/javascript'>");
		    pw.println("alert('OTP sent to your email: " + email + "');");
		    pw.println("window.location='verifyOtp.jsp';");
		    pw.println("</script>");

            
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3>Error sending OTP. Check server logs.</h3>");
        }
    }
}
