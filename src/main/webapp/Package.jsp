<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.org.Package" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Trip'Zo Packages</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body {
    background: #f7e4dd;
    font-family: 'Segoe UI', sans-serif;
}

.section-title {
    margin-top: 120px;
}

.package-card {
    border: none;
    border-radius: 18px;
    overflow: hidden;
    transition: 0.3s;
    background: #fff;
}

.package-card img {
    height: 220px;
    object-fit: cover;
}

.package-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 12px 30px rgba(0,0,0,0.15);
}

.price {
    font-size: 20px;
    font-weight: bold;
    color: #dc3545;
}

.features {
    font-size: 13px;
    color: #777;
}

@media(max-width:768px){
    .section-title{
        margin-top:100px;
        text-align:center;
    }
}


.logo-img{
  height: 70px;
  width: auto;
  object-fit: contain;
}

@media (max-width:480px){
  .logo-img{
    height: 65px;
  }
}

@media (min-width:768px){
  .logo-img{
    height: 95px;
  }
}



.logo-img{
  height:40px;
  width:auto;
  transition:0.3s;
}

@media (min-width:768px){
  .logo-img{height:60px;
    margin-left: 40px;
  }
}

@media (min-width:992px){
  .logo-img{height: 70px;
    margin-left: 110px;}
}

*{
  margin:0;
  padding:0;
  box-sizing:border-box;
}

.head1{
  height:auto !important;
  padding:8px 0;
}

.logo-img{
  height:50px;
}

@media (max-width:991px){

  .navbar-collapse{
    background:#f8f9fa;
    padding:15px;
    border-radius:10px;
    margin-top:10px;
  }

  .navbar-nav .nav-item{
    margin:8px 0;
  }

  .navbar-collapse .btn{
    width:48%;
    margin-top:10px;
  }

  .navbar-collapse .btn + .btn{
    margin-left:4%;
  }

}

.Destination{
  margin-top:70px;
  height:420px;
  background:url('./Images/Illustrations/waves-crashing-on-beach.jpg') center/cover no-repeat;
  display:flex;
  align-items:center;
}

.Destination-text{
  padding:20px;
}

.Destination-text .display-1{
  font-size:38px;
}

.Destination-text .display-6{
  font-size:18px;
}

@media (max-width:576px){
  .Destination{
    height:450px;
  }
}

.about{
  margin-top:40px;
}

img{
  max-width:100%;
  height:auto;
}

.package-card img{
  height:200px;
  object-fit:cover;
}

@media (min-width:768px){

  .logo-img{
    height:65px;
  }

  .Destination{
    height:520px;
  }

  .Destination-text .display-1{
    font-size:60px;
  }

}

@media (min-width:992px){

  .Destination{
    height:580px;
  }

  .Destination-text .display-1{
    font-size:80px;
  }

}
</style>
</head>

<body>

<header>
    <nav class="position-fixed top-0 w-100 head1 bg-light navbar navbar-expand-lg"
         style="height: 105px; position: relative; z-index:100;">

        <div class="container-fluid">

            <!-- LOGO -->
		    <a class="navbar-brand d-flex align-items-center" href="#">
		  		<img src="./Images/Illustrations/Tripzo.png"
		       class="logo-img "
		       alt="Tripzo Logo"
		       >
			</a>
		     <button class="navbar-toggler"
                    type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#navbarNav"
                    aria-controls="navbarNav"
                    aria-expanded="false"
                    aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="d-lg-flex justify-content-end collapse navbar-collapse me-lg-5"
                 id="navbarNav">

                <ul class="navbar-nav unorder">

                    <li class="nav-item uitem" style="font-family: cursive;">
                        <a class="nav-link active p-lg-3 fs-5"
                           aria-current="page"
                           href="index.jsp">HOME</a>
                    </li>

                    <li class="nav-item uitem" style="font-family: cursive;">
                        <a class="nav-link p-lg-3 fs-5"
                           href="packages">PACKAGES</a>
                    </li>

                    <li class="nav-item uitem" style="font-family: cursive;">
                        <a class="nav-link p-lg-3 fs-5"
                           href="Contact.jsp">CONTACT</a>
                    </li>

                </ul>

                <div class="d-lg-none fw-bolder">
                    <!--
                    <button onclick="NextLogin()"
                            type="button"
                            class="border rounded-3 btn btn-danger fs-5"
                            style="font-family:sans-serif;">
                        Login
                    </button>
                    -->

                    <button onclick="NextLogout()"
                            type="button"
                            class="border rounded-3 btn btn-danger fs-5">
                        Logout
                    </button>
                </div>

            </div>

            <div class="me-lg-4 d-none d-lg-block">
                <!--
                <button onclick="NextLogin()"
                        type="button"
                        class="border rounded-3 btn btn-danger fs-5"
                        style="font-family:sans-serif">
                    Login
                </button>
                -->
            </div>

        </div>
    </nav>
</header>


<br>	
<!-- TITLE -->
<div class="container">
<h2 class="section-title display-6"  style="font-family: serif;">
<span class="text-danger " style="font-weight: 30px;" >|</span> TRIP'ZO PACKAGES
</h2>
</div>

<!-- PACKAGES -->
<div class="container mt-4 mb-5">
<div class="row g-4">

<%
List<Package> packages = (List<Package>) request.getAttribute("packages");

if (packages != null) {
for (Package p : packages) {
%>

<div class="col-xl-3 col-lg-4 col-md-6 col-12">

<div class="card package-card h-100 shadow-sm">

<!-- IMAGE -->
<img src="<%= request.getContextPath() + "/" + p.getImagePath() %>" class="card-img-top">

<!-- BODY -->
<div class="card-body text-center">

<h5 class="fw-bold"><%= p.getPackage_Name() %></h5>

<p class="text-muted mb-1">📍 <%= p.getDestinations() %></p>

<div class="d-flex justify-content-between px-3 mb-2">
<span>⏳ <b><%= p.getDuration() %> Days</b></span>
<span class="price">₹ <%= p.getPrice() %></span>
</div>

<p class="features mb-3">
🏨 Hotel • 🍽 Food • 🚗 Transport • 🎯 Sightseeing
</p>

<a href="viewPackage?id=<%= p.getPid() %>" 
   class="btn btn-danger w-100 rounded-pill">
   View Details
</a>

</div>
</div>
</div>

<%
}
}
%>

</div>
</div>

<!-- FOOTER -->
  <!-- Footer Section -->
<footer class="text-center text-lg-start text-white mt-5" style="background: #0b3c5d;">
  <div class="container p-4">

    <div class="row">

      <div class="col-lg-3 col-md-6 mb-4 mb-md-0">
        <h5 class="text-uppercase fw-bold">Trip'Zo Tours</h5>
        <p class="mt-3">
          Your trusted travel partner offering the best tours, destinations, and
          unforgettable experiences worldwide.
        </p>
      </div>

      <div class="col-lg-3 col-md-6 mb-4 mb-md-0">
        <h5 class="text-uppercase fw-bold mb-3">About</h5>
        <ul class="list-unstyled">
          <li class="mb-2"><a href="index.jsp" class="text-white text-decoration-none">Home</a></li>
          <li class="mb-2"><a href="Package.jsp" class="text-white text-decoration-none">Packages</a></li>
          <li class="mb-2"><a href="Contact.jsp" class="text-white text-decoration-none">Contact Us</a></li>
        </ul>
      </div>

      <div class="col-lg-3 col-md-6 mb-4 mb-md-0">
        <h5 class="text-uppercase fw-bold mb-3">Services</h5>
        <ul class="list-unstyled">
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Hotel Booking</a></li>
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Tour Packages</a></li>
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Destination Information</a></li>
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Customer Support </a></li>
        </ul>
      </div>

      <div class="col-lg-3 col-md-6 mb-4 mb-md-0">
        <h5 class="text-uppercase fw-bold mb-3">Contact</h5>
        <p><i class="bi bi-geo-alt-fill"></i> Pune , Maharashtra, India</p>
        <p><i class="bi bi-envelope-fill"></i> tripzotours8@gmail.com</p>
        <p><i class="bi bi-telephone-fill"></i> +91 8575444833</p>


        <div class="d-flex gap-3 mt-3">
          <a href="#" class="text-white"><i class="bi bi-facebook fs-4"></i></a>
          <a href="#" class="text-white"><i class="bi bi-instagram fs-4"></i></a>
          <a href="#" class="text-white"><i class="bi bi-twitter fs-4"></i></a>
        </div>
      </div>

    </div>
  </div>


  <div class="text-center p-3" style="background: #072f49;">
    © 2026 Trip'Zo Tourism Management System All Rights Reserved.
  </div>
</footer>
  <script src="./JavaScript/Script.js"></script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
