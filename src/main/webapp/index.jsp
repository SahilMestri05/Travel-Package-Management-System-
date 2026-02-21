<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>index-Page</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="shortcut icon"  >
    <link rel="stylesheet" href="./CSS/Style.css">
</head>
<style>
 /* ===== Logo Responsive Size ===== */
.logo-img{
  height: 70px;
  width: auto;
  object-fit: contain;
}

/* Small Mobile */
@media (max-width:480px){
  .logo-img{
    height: 65px;
  }
}

/* Tablet */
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


/* ===== RESET ===== */
*{
  margin:0;
  padding:0;
  box-sizing:border-box;
}

/* ===== NAVBAR MOBILE FIX ===== */
.head1{
  height:auto !important;
  padding:8px 0;
}

.logo-img{
  height:50px;
}

/* Mobile Menu */
@media (max-width:991px){

  /* Navbar collapse full width */
  .navbar-collapse{
    background:#f8f9fa;
    padding:15px;
    border-radius:10px;
    margin-top:10px;
  }

  /* Menu items vertical spacing */
  .navbar-nav .nav-item{
    margin:8px 0;
  }

  /* Login Register buttons under menu */
  .navbar-collapse .btn{
    width:48%;
    margin-top:10px;
  }

  .navbar-collapse .btn + .btn{
    margin-left:4%;
  }

}

/* ===== HERO MOBILE FIX ===== */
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

/* Prevent overlap */
@media (max-width:576px){
  .Destination{
    height:450px;
  }
}

/* ===== ABOUT FIX ===== */
.about{
  margin-top:40px;
}

/* Image responsive */
img{
  max-width:100%;
  height:auto;
}

/* ===== CARD FIX ===== */
.package-card img{
  height:200px;
  object-fit:cover;
}

/* ===== TABLET ===== */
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

/* ===== DESKTOP ===== */
@media (min-width:992px){

  .Destination{
    height:580px;
  }

  .Destination-text .display-1{
    font-size:80px;
  }

}
</style>
<body  style="background-color: rgb(237, 203, 194);">
  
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
          <a  class="nav-link  p-lg-3 fs-5 " href="packages" >PACKAGES</a>
        </li>
        <li class="nav-item uitem" style="font-family: cursive;">
          <a class="nav-link  p-lg-3 fs-5" href="Contact.jsp">CONTACT</a>
        </li>
        
      </ul>
       <div class="  d-lg-none fw-bolder">
        <!--<button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif;">Login</button>    -->
         <button onclick="NextLogout()" type="button" class=" border rounded-3  btn btn-danger fs-5">Logout </button> 
            <a href="UserProfile" class="btn btn-outline-dark" style="font-family: cursive;">My Account</a>
          
    </div>
    </div>

    <div class="me-lg-4 d-none d-lg-block">
   <!--  <button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif">Login</button>   -->
   <!-- <button onclick="NextLogout()" type="button" class=" border rounded-3  btn btn-danger fs-5" style="font-family:sans-serif;">Logout</button>   --> 
   <a href="Logout" class="btn btn-danger" style="font-family: cursive;">Logout</a>
   <a href="UserProfile" class="btn btn-outline-dark" style="font-family: cursive;">My Account</a>
   
  </div>
  </div>
</nav>
  </header>
<!-- </header> -->

<section class="section1 ">
        <div class="Destination">
            <div class=" Destination-text display-4 fw-bold  ">
              <p class="display-1" >Explore The World</p>
              <p class="display-6">Discover amazing destinations.</p>
            </div>
        </div>
</section>

  
<section class="container">
        <div class=" row">
            <div class=" about col-lg-6  sect2  g-lg-5 " >
                  <p class="h1  mb-4" style="text-transform: capitalize; font-family:'Gill Sans', 'Gill Sans MT', Calibri, 'Trebuchet MS', sans-serif; color: rgb(184, 34, 34);">The journey matters more than the destination...</p>
                  <p class="fs-4" style="font-family:sans-serif">Tourism places are locations that attract visitors for leisure, education, culture, adventure, religion, or relaxation. These places play an important role in promoting cultural exchange, economic development, and global understanding. Tourism places can be natural, historical, cultural, religious, or modern attractions, and each type offers a unique experience to travelers.</p>

                  <p class="fs-4" style="font-family:sans-serif;">Tourism has become one of the fastest-growing industries in the world. People travel to tourism places to explore new environments, learn about different cultures, enjoy natural beauty, and take a break from their daily routine. Tourism places help preserve heritage, create employment, and contribute significantly to local and national economies.</p>
            </div>

            <div class="col-lg-6 pt-4">
                  <img src="./Images/Illustrations/Historic.jpg" width="640" height="500" class="img-fluid  border border-light border-3 rounded-3" alt="">
            </div>
        </div>
</section>
  


<section class="container my-5">
    <h1 class="mb-lg-5 mb-4" style="font-family: cursive; margin-top: 100px;"><b class="text-danger">|</b>TRAVEL MADE BETTER !</h1>

    <div class="row g-4">

        <!-- Card 1 -->
        <div class="col-md-6 col-lg-3">
            <div class="card package-card shadow">
                <img src="./Images/Illustrations/waves-crashing-on-beach.jpg" height="250px" class="card-img-top">
                <div class="card-body  p-4">
                    <h5 class="card-title text-center mb-3 " style="font-family:Cambria, Cochin, Georgia, Times, 'Times New Roman', serif; font-weight: bolder; font-size: 25px; ">Beach Paradise</h5>
                    <p class="card-text text-center" style="text-transform: capitalize;">Unwind on pristine golden shores where calm waves and clear blue waters refresh your soul.</p>
                </div>
            </div>
        </div>

        <!-- Card 2 -->
        <div class="col-md-6 col-lg-3">
            <div class="card package-card shadow">
                <img src="./Images/Illustrations/palm-trees-sky.jpg" height="250px" class="card-img-top">
                <div class="card-body  p-4">
                    <h5 class="card-title text-center mb-3" style="font-family:Cambria, Cochin, Georgia, Times, 'Times New Roman', serif; font-weight: bolder; font-size: 25px;">Mountain Adventure</h5>
                    <p class="card-text text-center" style="text-transform: capitalize;">Experience the thrill of scenic trails, fresh mountain air, and nature at its most inspiring.</p>
                </div>
            </div>
        </div>

        <!-- Card 3 -->
        <div class="col-md-6 col-lg-3">
            <div class="card package-card shadow">
                <img src="./Images/Illustrations/City.jpg" height="250px" class="card-img-top">
                <div class="card-body p-4">
                    <h5 class="card-title text-center mb-3" style="font-family:Cambria, Cochin, Georgia, Times, 'Times New Roman', serif; font-weight: bolder; font-size: 25px;">City Tour</h5>
                    <p class="card-text text-center" style="text-transform: capitalize;">Discover vibrant streets, modern skylines, and the unique cultural pulse of every city.</p>
                </div>
            </div>
        </div>

        <!-- Card 4 -->
        <div class="col-md-6 col-lg-3">
            <div class="card package-card shadow">
                <img src="./Images/Illustrations/Historic.jpg" height="250px" class="card-img-top">
                <div class="card-body  p-4">
                    <h5 class="card-title text-center mb-3 " style="font-family:Cambria, Cochin, Georgia, Times, 'Times New Roman', serif; font-weight: bolder; font-size: 25px;">Historical Places</h5>
                    <p class="card-text text-center" style="text-transform: capitalize;">Explore timeless monuments and walk through heritage sites where history still speaks.</p>
                </div>
            </div>
        </div>

    </div>
  </section>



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


  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
   integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
    
  <script src="./JavaScript/Script.js"></script>
    
</body>
</html>