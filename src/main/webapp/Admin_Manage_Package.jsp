<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Packages | Travel Admin</title>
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
    <h3 class="mb-4 " style="font-family:serif;">TRIP'ZO PACKAGES</h3>

    <div class="d-flex justify-content-between align-items-center mb-3">
        <span class="badge bg-dark" style="font-size:0.95rem;">
            Total Packages: ${pkg.size()}
        </span>
    </div>

    <div class="card mb-5">
        <div style="padding:15px;">
           <button onclick="goto_package_Add()" class="btn btn-danger"
           style="border-radius:8px;">
            <i class="bi bi-plus-lg"></i> Add Package
           </button>
        </div>

        <div class="card-body table-responsive pt-0">
            <table class="table table-bordered table-hover text-center align-middle" style="min-width:900px;">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Package Name</th>
                        <th>Destination</th>
                        <th>Duration</th>
                        <th>Hotel</th>
                        <th>Food</th>
                        <th>Activities</th>
                        <th>Price</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="p" items="${pkg}">
                        <tr>
                            <td>${p.pid}</td>
                            <td>${p.package_Name}</td>
                            <td>${p.destinations}</td>
                            <td>${p.duration}</td>
                            <td>${p.hotel}</td>
                            <td>${p.food}</td>
                            <td>${p.activities}</td>
                            <td>₹${p.price}</td>
                            <td>
                                <div class="d-flex justify-content-center gap-2">
                                    <a href="${pageContext.request.contextPath}/Admin_Edit_Package_servlet?pid=${p.pid}"
                                       class="btn btn-outline-primary btn-sm">
                                       <i class="bi bi-pencil-square"></i>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/Admin_DeletePackageServlet?pid=${p.pid}"
                                       class="btn btn-outline-danger btn-sm"
                                       onclick="return confirm('Delete this Package?');">
                                        <i class="bi bi-trash"></i>
                                    </a>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
function goto_package_Add(){
    window.location.href='Admin_add_package.jsp';
}
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>