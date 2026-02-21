<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kokan</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
    <link rel="stylesheet" href="./CSS/Style.css">

</head>
<style>
  .package-card {
    transition: all 0.2s ease-in-out;
    cursor: pointer;
	}

	.package-card:hover {
    transform: translateY(-10px) scale(1.03);
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.3);
	}
  
@media(max-width: 320px) {
  .iframe-r{
    width: 300px;
  }
  .book{
    width:150px !important;
    
  }
  .rajasthan{
    font-size: 15px;
    margin-left: 10px;
  }

}

@media(max-width: 768px) {
  .book{
    width: 200px !important;
  }
  .rajasthan{
    font-size: 25px;
    
  }
}

@media(max-width: 992px) {
  .book{
    width: 400px;
  }
 
}
</style>
<body style="background-color: rgb(103, 228, 135);">
    
    <header>
  <nav class="position-fixed top-0 w-100 head1 bg-light navbar navbar-expand-lg  " style="height: 105px; position: relative; z-index:100; ">
  <div  class="container-fluid   ">
    <a style="font-size: 20px;  font-family:cursive "class=" ms-md-1 navbar-brand  d-block d-lg-none " href="#">TRIP'ZO</a>
    <a  style="font-size: 30px;  font-family:cursive " class="logo navbar-brand  d-none d-lg-block  p-4" href="#">TRIP'ZO </a>

    <button class="navbar-toggler " type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon "></span>
    </button>
    <div class="d-lg-flex justify-content-end collapse navbar-collapse  me-lg-5" id="navbarNav">
      <ul class="navbar-nav unorder">
        <li class="nav-item uitem" style="font-family: cursive;">
          <a class="nav-link active p-lg-3  fs-5 " aria-current="page"  href="./index.jsp">HOME</a>
        </li>
        <li class="nav-item uitem" style="font-family: cursive;">
          <a  class="nav-link  p-lg-3 fs-5 " href="./Package.jsp" >PACKAGE'S</a>
        </li>
        <li class="nav-item uitem" style="font-family: cursive;">
          <a class="nav-link  p-lg-3 fs-5" href="./Contact.jsp">CONTACT</a>
        </li>
        
      </ul>
       <div class="  d-lg-none fw-bolder">
        <!-- <button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif;">Login</button>  
         <button onclick="NextRegister()" type="button" class=" border rounded-3  btn btn-danger fs-5">Register </button>   -->
    </div>
    </div>

    <div class="me-lg-4 d-none d-lg-block">
    <!-- <button onclick="NextLogin()" type="button" class=" border rounded-3  btn btn-danger fs-5 " style="font-family:sans-serif">Login</button>  
    <button onclick="NextRegister()" type="button" class=" border rounded-3  btn btn-danger fs-5" style="font-family:sans-serif;">Register</button>   -->
  </div>
  </div>
</nav>
  </header>
<!-- </header> -->

<section class="container" style="margin-top: 150px;">
 <div class="row ">
   <div class="col-lg-6 p-md-5">
      <h1 class="display-2  fw-bolder " style="color: rgb(4, 82, 29);">KOKAN</h1>
      <p class=" fs-5" style="font-family:Cambria, Cochin, Georgia, Times, 'Times New Roman', serif;">Konkan is a beautiful coastal region in Maharashtra known for its pristine beaches, lush greenery, delicious seafood, and rich cultural heritage. Stretching along the Arabian Sea, it offers a perfect blend of natural beauty and traditional charm.</p>

      <p class="fs-5" style="font-family:Cambria, Cochin, Georgia, Times, 'Times New Roman', serif;">The region is famous for places like Ratnagiri, Alibaug, Ganpatipule, and Sindhudurg, where travelers enjoy beach activities, water sports, fort visits, and peaceful village life. With its coconut-lined shores, historic temples, waterfalls, and the world-famous Alphonso mangoes, Konkan is one of India’s most relaxing and scenic holiday destinations.</p>
    </div>
    <div class="  col-lg-6 mt-lg-5 " >

        
        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d7813854.025088791!2d68.56292286401833!3d17.00608086453561!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3bbe4e9768b9a8ab%3A0x9d8dcc18b10d5f17!2sKonkan!5e0!3m2!1sen!2sin!4v1765516770907!5m2!1sen!2sin" width="600" height="450" style="border:0;" allowfullscreen="" loading="lazy" class=" iframe-r ms-md-5"  referrerpolicy="no-referrer-when-downgrade"></iframe>

        </div>
 </div>
</section>



<section class="container">
  <h1 class="rajasthan" style="font-family: cursive; margin-top: 50px;"><b class=" text-danger ">|</b> PACKAGES FOR KOKAN</h1>
<div class="mt-lg-5 mt-md-5 mt-4">
  <div class="container">
    <div class="mb-md-4 mb-3">
              <div class="card package-card shadow ">
                    <div class="card-body  p-4">
                        
                        <p class="fs-5" ><b style="font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif">DESTINATION :</b> Ratnagiri, Sindhudurg, Alibaug, Dapoli, Chiplun, Ganpatipule, Kudal, Vengurla etc.</p>
                        
                    </div>
              </div>
      </div>
  </div>

  <div class="container">
    <div class="mb-md-4 mb-3">
              <div class="card package-card shadow ">
                    <div class="card-body  p-4">
                        <p class="fs-5" ><b style="font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif">DURATION :</b>  8 Days.</p>
                    </div>
              </div>

              <div class="card package-card shadow mt-4 ">
                    <div class="card-body  p-4">
                        <p class="fs-5" ><b style="font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif">HOTEL :</b>  4-Star Hotel.</p>
                    </div>
              </div>

              <div class="card package-card shadow mt-4 ">
                    <div class="card-body  p-4">
                        <p class="fs-5" ><b style="font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif">FOOD :</b>  Lunch.</p>
                    </div>
              </div>

              <div class="card package-card shadow mt-4 ">
                    <div class="card-body  p-4">
                        <p class=" fs-5"><b style="font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif">ACTIVITIES :</b></p>

                        <p class=" fs-5" style="font-family:Georgia, 'Times New Roman', Times, serif;"><b style="font-family: cursive">1. Beach Activities : </b> Swimming, sunbathing, beach walks etc.</p>
                        <p class="  fs-5" style="font-family:Georgia, 'Times New Roman', Times, serif;"><b style="font-family: cursive">2. Water Sports : </b> Scuba diving, snorkeling, parasailing, jet skiing etc.</p>   
                        <p class="  fs-5" style="font-family:Georgia, 'Times New Roman', Times, serif;"><b style="font-family: cursive">3. Trekking & Nature Trails : </b> Forest treks, coastal treks, waterfall hikes etc.</p>                     
                        <p class="  fs-5" style="font-family:Georgia, 'Times New Roman', Times, serif;"><b style="font-family: cursive">4. Fort Exploration  : </b> Sindhudurg Fort, Vijaydurg Fort, Ratnadurg Fort  etc.</p>                     
                  
                    </div>
              </div>

              <div class="card package-card shadow mt-4 ">
                    <div class="card-body  p-4">
                        <p class="fs-5" ><b style="font-family:'Franklin Gothic Medium', 'Arial Narrow', Arial, sans-serif">PRICE:</b> 18000 /- (Per Person)</p>
                    </div>
              </div>

      </div>
  </div>

  <div class=" text-center ">
    <button onclick="Book_Now()" style="font-family:Georgia, 'Times New Roman', Times, serif; font-size: 20px;" class=" book  btn btn-danger p-2 w-25">Book Now</button>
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
        <p><i class="bi bi-envelope-fill"></i> Trip'ZoTours11gmail.com</p>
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
    © 2025 Trip'Zo Tourism Management System — All Rights Reserved.
  </div>
</footer>
<!-- Script -->
<script type="text/javascript">
function Book_Now(){
	window.location.href="Booking.jsp";
}
</script>



    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
    integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4" crossorigin="anonymous"></script>
    <script src="./JavaScript/Script.js"></script>
</body>
</html>