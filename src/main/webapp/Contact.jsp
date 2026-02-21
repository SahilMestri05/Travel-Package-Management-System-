<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>Contact</title>
</head>
<style>
    .contact-body{
        background-image: linear-gradient(rgba(15, 108, 230, 0.499), rgba(63, 17, 17, 0)),url('./Images/Illustrations/City.jpg');
        
        background-repeat: no-repeat;
        background-size: cover;
        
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
<body class="contact-body">
   
    
  <header>
  <nav class="position-fixed top-0 w-100 head1 bg-light navbar navbar-expand-lg  " style="height: 105px; position: relative; z-index:100; ">
  <div  class="container-fluid   ">
    <!-- Logo -->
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
         <!-- <button onclick="NextLogout()" type="button" class=" border rounded-3  btn btn-danger fs-5">Logout </button>  -->
    </div>
    </div>

    <div class="me-lg-4 d-none d-lg-block">
   <!--  <button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif">Login</button>   -->
    <!-- <button onclick="NextLogout()" type="button" class=" border rounded-3  btn btn-danger fs-5" style="font-family:sans-serif;">Logout</button>   -->
  </div>
  </div>
</nav>
  </header>
<!-- </header> -->

    <section class="container-fluid  py-5">
        <div class="container  bg-opacity-50 w-100 w-md-75 w-lg-50 text-center  rounded-3"
             style="padding: 20px; margin-top: 90px;">

            <h1 style="font-family: serif; color: black;" class="p-4">CONTACT US</h1>

            <form>

                <div class="mx-auto mb-4" style="max-width: 500px;">
                    <input type="text" class=" p-3 form-control" placeholder="Enter Your Name" style="font-family: cursive; font-size: larger;"  required>
                </div>

                <div class="mx-auto mb-4" style="max-width: 500px;">
                    <input type="email" class="p-3 form-control"  style="font-family: cursive; font-size: larger;" placeholder="Enter Your Email" required>
                </div>

                <div class="mx-auto mb-4" style="max-width: 500px;">
                    <textarea class="form-control p-3" rows="5" style="font-family: cursive; font-size: larger;" placeholder="Enter Your Message" required></textarea>
                </div>

                <div class="mb-4">
                    <button class="btn btn-danger w-50  py-2" style="font-family:Georgia, 'Times New Roman', Times, serif; font-size: larger;" type="button">SUBMIT</button>
                </div>

            </form>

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
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Home</a></li>
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Packages</a></li>
          <li class="mb-2"><a href="#" class="text-white text-decoration-none">Contact Us</a></li>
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
