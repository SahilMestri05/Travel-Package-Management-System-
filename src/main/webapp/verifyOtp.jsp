<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Verify OTP</title>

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
        padding: 32px;
        border-radius: 12px;
        background: #ffffff;
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        animation: fadeIn 0.6s ease-in-out;
        text-align: center;
    }

    .title {
        font-weight: 600;
        margin-bottom: 20px;
        color: #2c5364;
    }

    .otp-input {
        font-size: 20px;
        letter-spacing: 4px;
        text-align: center;
        font-weight: 600;
    }

    .btn-custom {
        width: 100%;
        background: linear-gradient(90deg, #0072ff, #00c6ff);
        border: none;
        color: white;
        font-weight: 500;
        transition: 0.3s;
    }

    .btn-custom:hover {
        transform: scale(1.03);
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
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

    <h4 class="title">OTP Verification</h4>
    <p class="text-muted" style="font-size: 14px;">Enter the 6-digit code sent to your email</p>

    <form action="VerifyOtpServlet" method="post">

        <div class="mb-3">
            <input type="text" name="otp" class="form-control otp-input" placeholder="------" maxlength="6" required>
        </div>

        <button type="submit" class="btn btn-custom">Verify OTP</button>

    </form>

</div>

</body>
</html>
