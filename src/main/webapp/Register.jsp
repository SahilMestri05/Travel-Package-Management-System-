<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet"href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
    <link rel="stylesheet" href="./CSS/Login.css">

</head>
<body>

<section class="register-card" aria-labelledby="regTitle">
  <h1 id="regTitle" class="register-title" style="font-family: cursive;">REGISTER</h1>

  <form id="registerForm" action="Register_Servlet" method="get" onsubmit="return Next(event)" >

    <div class="row">
	    <div class="input-wrapper col-lg-6">
	        <label for="first_name" style="font-family: cursive;">First Name</label>
	    	<input id="first_name" name="first_name" class="form-control" style="font-family: cursive;"
	        type="text" placeholder="Enter First Name" required>
	    </div> 
	    
	    <div class="input-wrapper col-lg-6">
	    	<label for="last_name" style="font-family: cursive;">Last Name</label>
	     	<input id="last_name" name="last_name" class="form-control" style="font-family: cursive;"
	        type="text" placeholder="Enter last Name" required>
	    </div> 
    </div>
    
    <label for="email" style="font-family: cursive;">Email</label>
    <div class="input-wrapper">
      <input id="email" name="email" class="form-control"
             type="email"
              style="font-family: cursive;"
               placeholder="Enter email"
                pattern=".+@gmail\.com$"
                 title="Only Gmail accounts (ending in @gmail.com) are allowed"
              required>
      <i class="fa-solid fa-envelope"></i>
    </div>

    <label for="phone" style="font-family: cursive;">Phone Number</label>
    <div class="input-wrapper">
      <input id="phone" name="phone" class="form-control"
             type="tel" placeholder="Enter phone number" style="font-family: cursive;"
             pattern="[0-9\s\-\+()]{6,20}" maxlength="10" required>
      <i class="fa-solid fa-phone"></i>
    </div>

    
    <label for="password" style="font-family: cursive;">Password</label>
    <div class="input-wrapper">
      <input id="password" name="password" class="form-control"
             type="password" style="font-family: cursive;" placeholder="Enter password" 
             pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
             title="Password must be at least 8 characters and include uppercase, lowercase, number, and special character"
              required>
      <i class="fa-solid fa-lock"></i>
    </div>

     
		<label for="password" style="font-family: cursive;">Confirm Password</label>
    <div class="input-wrapper">
      <input id="password" name="Confirmpassword" class="form-control"
             type="password" style="font-family: cursive;" placeholder="Confirm password" 
             pattern="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$"
             title="Password must be at least 8 characters and include uppercase, lowercase, number, and special character"
             
             required >
      <i class="fa-solid fa-lock"></i>
    </div>     
      
    <button onclick="Login.jsp" style="font-family: cursive;" class="btn-create" value="submit" type="submit">Create Account</button>
  </form>
</section>

<script src="/JavaScript/Script.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>

