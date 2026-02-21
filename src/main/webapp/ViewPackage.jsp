<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
   <%@ page import="com.org.Package" %>
<%
Package p = (Package) request.getAttribute("package");
%>

<!DOCTYPE html>
<html>
<head>
    <title><%= p.getPackage_Name() %></title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: #f7e6d5;
        }

        .package-img {
            width: 100%;
            max-height: 420px;
            object-fit: cover;
            border-radius: 15px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.2);
        }

        .info-card {
            border-radius: 12px;
            transition: 0.2s;
        }

        .info-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
        }

        .title-bar {
            border-left: 6px solid #dc3545;
            padding-left: 12px;
            margin-bottom: 20px;
        }
        
        .image-title {
            position: absolute;
            top: 15px;
            left: 20px;
            background: rgba(0,0,0,0.55);
            color: white;
            padding: 10px 18px;
            border-radius: 8px;
            font-size: 28px;
            font-weight: bold;
            letter-spacing: 1px;
        }
		.hero-section {
		    position: relative;
		    width: 100%;
		    height: 420px;
		    border-radius: 15px;
		    overflow: hidden;
		    box-shadow: 0 8px 18px rgba(0,0,0,0.25);
		}
		
		.hero-img {
		    width: 100%;
		    height: 100%;
		    object-fit: cover;
		}
		
		.hero-section::after {
		    content: "";
		    position: absolute;
		    inset: 0;
		    background: linear-gradient(to top, rgba(0,0,0,0.65), rgba(0,0,0,0.15));
		}
		
		.hero-overlay {
		    position: absolute;
		    bottom: 30px;
		    left: 30px;
		    color: #fff;
		    z-index: 2;
		}
		
		.hero-title {
		    font-size: 38px;
		    font-weight: 700;
		    margin-bottom: 5px;
		    letter-spacing: 1px;
		}
		
		.hero-sub {
		    font-size: 16px;
		    opacity: 0.9;
		}
		.pro-card {
		    background: rgba(255,255,255,0.85);
		    backdrop-filter: blur(8px);
		    border-radius: 16px;
		    padding: 22px;
		    box-shadow: 0 6px 18px rgba(0,0,0,0.08);
		    transition: all 0.25s ease;
		    height: 100%;
		    border: 1px solid rgba(0,0,0,0.05);
		}
		
		.pro-card:hover {
		    transform: translateY(-6px);
		    box-shadow: 0 14px 30px rgba(0,0,0,0.15);
		}
		
		.card-icon {
		    font-size: 26px;
		    margin-bottom: 10px;
		}
		
		.pro-card h5 {
		    font-weight: 600;
		    margin-bottom: 6px;
		    color: #dc3545;
		}
		
		.pro-card p {
		    margin: 0;
		    color: #555;
		    font-size: 15px;
		}
		
		.price-card {
		    background: linear-gradient(135deg, #ff4e50, #dc3545);
		    border-radius: 18px;
		    padding: 28px;
		    text-align: center;
		    color: #fff;
		    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
		}
		
		.price-card h4 {
		    font-size: 32px;
		    font-weight: 700;
		    margin: 0;
		}
		
		.price-card span {
		    font-size: 16px;
		    font-weight: 400;
		    opacity: 0.9;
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
  <nav class="position-fixed top-0 w-100 head1 bg-light navbar navbar-expand-lg  " style="height: 105px; position: relative; z-index:100; ">
  <div  class="container-fluid   ">
    <!-- LOGO -->
    <a class="navbar-brand d-flex align-items-center" href="#">
  		<img src="./Images/Illustrations/Tripzo.png"
       class="logo-img "
       alt="Tripzo Logo"
       >
	</a>

    <button class="navbar-toggler " type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon "></span>
    </button>
    <div class="d-lg-flex justify-content-end collapse navbar-collapse  me-lg-5" id="navbarNav">
      <ul class="navbar-nav unorder">
        <li class="nav-item uitem" style="font-family: cursive;">
          <a class="nav-link active p-lg-3  fs-5 " aria-current="page"  href="index.jsp">HOME</a>
        </li>
        <li class="nav-item uitem" style="font-family: cursive;">
          <a  class="nav-link  p-lg-3 fs-5 " href="packages" >PACKAGE'S</a>
        </li>
        <li class="nav-item uitem" style="font-family: cursive;">
          <a class="nav-link  p-lg-3 fs-5" href="Contact.jsp">CONTACT</a>
        </li>
        
      </ul>
       <div class="  d-lg-none fw-bolder">
        <!--<button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif;">Login</button>    -->
         <button onclick="NextLogout()" type="button" class=" border rounded-3  btn btn-danger fs-5">Logout </button>  
    </div>
    </div>

    <div class="me-lg-4 d-none d-lg-block">
   <!--  <button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif">Login</button>   -->
    <button onclick="NextLogout()" type="button" class=" border rounded-3  btn btn-danger fs-5" style="font-family:sans-serif;">Logout</button>  
  </div>
  </div>
</nav>
  </header>
<!-- </header> -->
<br><br><br><br>
 <div class="text-start ms-lg-3 mt-4">
        <a href="packages"
		   class="btn btn-secondary btn-lg px-5 shadow">
		   Back
		</a>
    </div>

<div class="container py-5">
	
<div class="hero-section mb-5">
    <img src="<%= request.getContextPath() + "/" + p.getImagePath() %>" 
         class="hero-img">

    <div class="hero-overlay">
        <h1 class="hero-title"><%= p.getPackage_Name() %></h1>
        <p class="hero-sub">Explore • Travel • Experience</p>
    </div>
</div>

<div class="row g-4">

    <div class="col-lg-6">
        <div class="pro-card">
            <div class="card-icon">📍</div>
            <h5>Destinations</h5>
            <p><b class="fs-4"><%= p.getDestinations() %></b></p>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="pro-card">
            <div class="card-icon">🗓</div>
            <h5>Duration</h5>
            <p><b class="fs-4"><%= p.getDuration() %> Days</b></p>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="pro-card">
            <div class="card-icon">🏨</div>
            <h5>Hotel</h5>
            <p><b class="fs-4"><%= p.getHotel() %></b></p>
        </div>
    </div>

    <div class="col-lg-6">
        <div class="pro-card">
            <div class="card-icon">🍽</div>
            <h5>Food</h5>
            <p><b class="fs-4"><%= p.getFood() %></b></p>
        </div>
    </div>

    <div class="col-12">
        <div class="pro-card">
            <div class="card-icon">🎯</div>
            <h5>Activities</h5>
            <p><b class="fs-5"><%= p.getActivities() %></b></p>
        </div>
    </div>

    <div class="col-12">
        <div class="price-card">
            <h4> <b class="fs-3">₹ <%= p.getPrice() %></b> <span>/ per person</span></h4>
        </div>
    </div>

</div>

    <div class="text-center mt-4">
        <a href="Booking.jsp?package_name=<%= java.net.URLEncoder.encode(p.getPackage_Name(), "UTF-8") %>&price=<%= p.getPrice() %>"
		   class="btn btn-danger btn-lg px-5 shadow">
		   Book Now
		</a>
    </div>
</div>
  <script src="./JavaScript/Script.js"></script>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
   integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
</body>
</html>
