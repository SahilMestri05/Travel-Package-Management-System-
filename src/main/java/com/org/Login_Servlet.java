package com.org;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Login_Servlet")
public class Login_Servlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        //  Login First
        if ("admin@gmail.com".equals(email) && "321".equals(password)) {

            HttpSession session = req.getSession();
            session.setAttribute("user", email);
            session.setAttribute("role", "admin");

            resp.sendRedirect("Admin_BookingListServlet");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ProjectDB", "root", "sahil123");

            String sql = "SELECT * FROM User1 WHERE email=? AND passwords=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                // ✅ Create Session
                HttpSession session = req.getSession();
                session.setAttribute("user", email);
                session.setAttribute("role", "user");

                resp.sendRedirect("index.jsp");
            } else {
                resp.sendRedirect("Login.jsp?error=1");
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("Login.jsp?error=2");
        }
    }
}
