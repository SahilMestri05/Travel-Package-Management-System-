<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    HttpSession sessionObj = request.getSession(false);
    if (sessionObj != null && sessionObj.getAttribute("user") != null) {
        response.sendRedirect("index.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Travel Experience</title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

    <style>
        :root {
            --primary-blue: #007bff;
            --hover-blue: #0056b3;
            --glass-bg: rgba(255, 255, 255, 0.1);
            --glass-border: rgba(255, 255, 255, 0.2);
            --text-main: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            background: #0f0f0f; 
            background-image: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), url('./Images/Background/l5.jpg'); 
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            font-family: 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;
        }

        .login-container {
            width: 100%;
            max-width: 400px;
            padding: 20px;
            animation: fadeIn 0.8s ease-in-out;
        }

        .blur-card {
            background: var(--glass-bg);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border: 1px solid var(--glass-border);
            border-radius: 24px;
            padding: 40px 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
            transition: transform 0.3s ease;
        }

        
        .blur-card:hover {
            transform: translateY(-5px);
            border: 1px solid rgba(255, 255, 255, 0.4);
        }

        h2 {
            color: var(--text-main);
            font-size: 2rem;
            font-weight: 700;
            letter-spacing: -0.5px;
            margin-bottom: 30px;
            text-align: center;
            font-family: cursive;
        }

        .input-group-custom {
            position: relative;
            margin-bottom: 20px;
            font-family: cursive;
        }

        .form-control {
            height: 55px;
            border-radius: 12px;
            border: 1.5px solid transparent;
            padding-left: 20px;
            padding-right: 50px;
            font-size: 1rem;
            background: rgba(255, 255, 255, 0.9);
            transition: all 0.3s ease;
        }

        .form-control:focus {
            background: #ffffff;
            box-shadow: 0 0 0 4px rgba(0, 123, 255, 0.25);
            border-color: var(--primary-blue);
            outline: none;
        }

        .input-icon {
            position: absolute;
            top: 50%;
            right: 20px;
            transform: translateY(-50%);
            color: #666;
            font-size: 1.1rem;
            pointer-events: none;
            transition: color 0.3s ease;
        }

        .form-control:focus + .input-icon {
            color: var(--primary-blue);
        }

        .btn-login {
            background: var(--primary-blue);
            color: white;
            width: 100%;
            height: 55px;
            border-radius: 12px;
            border: none;
            font-weight: 600;
            font-size: 1.1rem;
            margin-top: 10px;
            transition: all 0.3s ease;
            box-shadow: 0 4px 12px rgba(0, 123, 255, 0.3);
        }

        .btn-login:hover {
            background: var(--hover-blue);
            box-shadow: 0 6px 20px rgba(0, 123, 255, 0.4);
            transform: translateY(-1px);
        }

        .links-container {
            margin-top: 20px;
            text-align: center;
        }

        .forget-link {
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            font-size: 0.9rem;
            transition: color 0.3s;
            font-family: cursive;
        }

        .forget-link:hover {
            color: #ffffff;
            text-decoration: underline;
            
        }

        .register-text {
            color: rgba(255, 255, 255, 0.7);
            margin-top: 30px;
            font-size: 0.95rem;
        }

        .register-link {
            color: var(--primary-blue);
            
            font-weight: 600;
            font-family: cursive;
        }

        .register-link:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

 
        @media (max-width: 350px) {
            .blur-card {
                padding: 30px 20px;
            }
            h2 { font-size: 1.75rem; }
            .form-control { height: 50px; }
        }
    </style>
</head>

<body>

    <div class="login-container">
        <div class="blur-card">
        <div class="d-flex justify-content-center align-content-center pb-4">
    <img class="w-25 mx-auto" src="./Images/Illustrations/user (2).png" alt="">
</div>
            <h2>LOGIN</h2>

            <%
                String error = request.getParameter("error");
                if ("1".equals(error)) {
            %>
                <div class="alert alert-danger py-2 text-center mb-4" style="font-size: 0.85rem; border-radius: 10px; background: rgba(220, 53, 69, 0.2); border: 1px solid rgba(220, 53, 69, 0.4); color: #ff9999;">
                    Invalid Email or Password
                </div>
            <% } %>

            <form action="Login_Servlet" method="post">
                <div class="input-group-custom">
                    <input type="email" class="form-control" placeholder="Email Address" name="email"
                    pattern=".+@gmail\.com$"
               		 title="Only Gmail accounts (ending in @gmail.com) are allowed"
                     required>
                    <i class="fa-solid fa-envelope input-icon"></i>
                </div>

                <div class="input-group-custom">
                    <input type="password" class="form-control" placeholder="Password" name="password" 
                                        required>
                    <i class="fa-solid fa-lock input-icon"></i>
                </div>

                <button type="submit" style="font-family: cursive;" class="btn-login">Login</button>

                <div class="links-container">
                    <a href="ForgotPassword.jsp" class="forget-link">Forgot password?</a>
                </div>

                <div class="text-center register-text">
                   Already Have an Account ? <a href="Register.jsp" class="register-link">Register</a>
                </div>
            </form>
        </div>
    </div>

</body>
</html>