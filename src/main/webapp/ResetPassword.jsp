<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reset Password</title>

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

    /* Modern Card */
    .card-box {
        width: 380px;
        padding: 35px;
        border-radius: 12px;
        background: #ffffff;
        box-shadow: 0 8px 25px rgba(0,0,0,0.25);
        animation: fadeIn 0.6s ease-in-out;
    }

    .title {
        text-align: center;
        font-weight: 600;
        margin-bottom: 25px;
        color: #2c5364;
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

    <h4 class="title">Reset Password</h4>

    <form action="ResetPasswordServlet" method="post">

        <div class="mb-3">
            <label class="form-label">New Password</label>
            <input type="password" name="newPassword" class="form-control" placeholder="Enter new password"
            pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
             title="Password must be at least 8 characters and include uppercase, lowercase, number, and special character"
             required>
        </div>

        <div class="mb-3">
            <label class="form-label">Confirm Password</label>
            <input type="password" name="confirmPassword" class="form-control" placeholder="Confirm password"
            pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
             title="Password must be at least 8 characters and include uppercase, lowercase, number, and special character"
             required>
        </div>

        <button type="submit" class="btn btn-custom">Update Password</button>

    </form>

</div>

</body>
</html>
