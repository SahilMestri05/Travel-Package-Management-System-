<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Users | Travel Admin</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body {
            background-color: #f4f6f9;
            background-image: url("./Images/Background/Admin_page.jpg");
            background-size: cover;
            background-attachment: fixed;
        }
          
        .navbar {
            background: white !important;
            padding: 0.8rem 1.5rem;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
        }

        .navbar-brand {
            font-weight: 700;
            letter-spacing: 1px;
        }

        .navbar-nav .nav-link {
            color: black !important;
            font-weight: 500;
            padding: 8px 16px;
            border-radius: 20px;
            transition: all 0.3s ease;
        }

        .navbar-nav .nav-link:hover {
            color: red !important;
        }

        .navbar-toggler {
            border-color: rgba(0,0,0,0.1);
        }

        .navbar-toggler-icon {
            background-image: url("data:image/svg+xml;charset=utf8,%3Csvg viewBox='0 0 30 30' xmlns='http://www.w3.org/2000/svg'%3E%3Cpath stroke='rgba(0, 0, 0, 1)' stroke-width='2' stroke-linecap='round' stroke-miterlimit='10' d='M4 7h22M4 15h22M4 23h22'/%3E%3C/svg%3E") !important;
        }

        .logo-img {
            height: 60px;
            width: auto;
            transition: all 0.3s ease;
        }

        @media (max-width: 991px) {
            .logo-img { height: 45px; }
            .navbar-brand { font-size: 1.1rem; }
        }

        @media (max-width: 576px) {
            .logo-img { height: 35px; }
            .navbar { padding: 0.5rem 1rem; }
        }

        .card {
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
          
        img { max-width:100%; height:auto; }
    </style>
</head>
<body>

<nav class="navbar navbar-expand-lg navbar-light sticky-top">
    <div class="container-fluid">
        
        <a class="navbar-brand d-flex align-items-center" href="#">
            <img src="./Images/Illustrations/Tripzo.png" class="logo-img" alt="Tripzo Logo">
        </a>
        
        <button class="navbar-toggler" type="button"
                data-bs-toggle="collapse"
                data-bs-target="#adminNav"
                aria-controls="adminNav"
                aria-expanded="false"
                aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="adminNav">
            <ul class="navbar-nav ms-auto mt-3 mt-lg-0">
                <li class="nav-item">
                    <a class="nav-link" style="font-size: 18px; font-family: cursive;" href="Admin_BookingListServlet">
                        <i class="bi bi-speedometer2 me-1"></i> Dashboard
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" style="font-size: 18px; font-family: cursive;" href="Admin_PackageListServlet">
                        <i class="bi bi-box-seam me-1"></i> Packages
                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" style="font-size: 18px; font-family: cursive;" href="Admin_UserListServlet">
                        <i class="bi bi-people me-1"></i> Users
                    </a>
                </li>

                <li class="nav-item ms-lg-3 mt-2 mt-lg-0">
                    <a href="Logout" class="btn btn-danger w-100" style="font-family: cursive;">Logout</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="container-fluid px-4 mt-4">
    <h3 class="mb-4 " style="font-family:serif;">TRIP'ZO USER MANAGEMENT</h3>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <span class="badge bg-dark" style="font-size:0.95rem;">
            Total Users: ${users.size()}
        </span>
    </div>

    <div class="card p-3 mb-5">
        <div class="table-responsive">
            <table class="table table-hover align-middle text-center" style="min-width:800px;">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>First Name</th>
                        <th>Last Name</th>
                        <th>Email</th>
                        <th>Mobile</th>
                        <th>Password</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="u" items="${users}">
                        <tr>
                            <td>${u.u_id}</td>
                            <td>${u.first_name}</td>
                            <td>${u.last_name}</td>
                            <td style="word-break:break-all;">
                                <i class="bi bi-envelope-fill text-primary me-1"></i> ${u.email}
                            </td>
                            <td>
                                <i class="bi bi-telephone-fill text-success me-1"></i> ${u.phone}
                            </td>
                            <td class="text-muted small">${u.passwords}</td>
                            <td>
                                <a href="${pageContext.request.contextPath}/Admin_DeleteUserServlet?uid=${u.u_id}"
                                   class="btn btn-outline-danger btn-sm px-3"
                                   onclick="return confirm('Are you sure you want to delete this user?');">
                                    <i class="bi bi-trash"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>