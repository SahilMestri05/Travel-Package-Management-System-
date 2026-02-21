<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

    /* Dark IT Gradient Background */
    body {
        height: 100vh;
        margin: 0;
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: 'Segoe UI', sans-serif;
    }

    /* Center Card */
    .card-box {
        width: 360px;
        padding: 30px;
        border-radius: 10px;
        background: #ffffff;
        box-shadow: 0 6px 20px rgba(0,0,0,0.25);

        /* Smooth Fade Animation */
        animation: fadeIn 0.7s ease-in-out;
    }

    .title {
        text-align: center;
        font-weight: 600;
        margin-bottom: 20px;
        color: #2c5364;
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(15px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

</style>
</head>

<body>

<div class="card-box">

    <h4 class="title">Forgot Password</h4>

    <form action="SendOtpServlet" method="post">

        <div class="mb-3">
            <label class="form-label">Email Address</label>
            <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
        </div>

        <button type="submit" class="btn btn-primary w-100">Send OTP</button>

    </form>

</div>

</body>
</html>
