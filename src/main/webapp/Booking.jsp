<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%
	String packageName = request.getParameter("package_name");
	String price = request.getParameter("price");
	
	if(packageName == null) packageName = "";
	if(price == null) price = "";
	%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Booking Form</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <style>
        body {
            background-image: url(./Images/Background/Login2.avif);
            background-repeat: no-repeat;
            background-size: cover;
            background-attachment: fixed;
            font-family: Arial, sans-serif;
            /* background: #f4f6f8; */
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 600px;
            margin: 40px auto;
            background: #ffffff;
            font-family: Arial, Helvetica, sans-serif;
            opacity: 0.9;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }
        label {
            display: block;
            margin-top: 12px;
            font-weight: bold;
        }
        input, select, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 14px;
        }
        textarea {
            resize: none;
        }
        .row {
            display: flex;
            gap: 10px;
        }
        .row div {
            flex: 1;
        }
        button {
            width: 100%;
            margin-top: 20px;
            padding: 12px;
            background: #007bff;
            border: none;
            color: #fff;
            font-size: 16px;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background: #0056b3;
        }
    </style>
</head>

<body>
<div class="container">
    <h2> Booking Form</h2>
		<form action="Booking_Servlet" method="post">

        <label for="name">Full Name : </label>
        <input type="text" id="name" name="name" placeholder="Enter your full name" required>

       <%
			HttpSession s = request.getSession(false);
			String userEmail = (String) s.getAttribute("user");
		%>
			
		<label>Email :</label>
		<input type="email" value="<%= userEmail %>" readonly>
			
        <label for="phone">Mobile Number : </label>
        <input type="tel" id="phone" name="phone" maxlength="10" placeholder="Enter your mobile number" required>
		
		<label for="package_name">Package Name : </label>
       <input type="text" id="package_name" name="package_name" value="<%= packageName %>" readonly>

        <label for="departure_date">Departure Date : </label>
        <input type="date" id="myDate" name="departure_date" required>
        
        <label for="persons">Number of Travelers : </label>
        <input type="number" id="persons" name="persons" min="1" value="1" required>
		
		<label>Price :(Per Person)</label>

		<input type="number" id="pricePerPerson" value="<%= price %>" readonly hidden>
		
		<input type="number" id="totalPrice" name="price" value="<%= price %>" readonly>



        <button type="submit" style="font-family: cursive;">
		    Confirm Your Booking
		</button>
    </form>
</div>
 <!--  <script type="text/javascript">
	document.getElementById("date").value =new Date().toISOString().slice(0, 10);
</script>-->
<script type="text/javascript">
    const personsInput = document.getElementById("persons");
    const pricePerPersonInput = document.getElementById("pricePerPerson");
    const totalPriceInput = document.getElementById("totalPrice");

    function updateTotalPrice() {
        let persons = parseInt(personsInput.value) || 1;
        let pricePerPerson = parseInt(pricePerPersonInput.value) || 0;

        totalPriceInput.value = persons * pricePerPerson;
    }

    personsInput.addEventListener("input", updateTotalPrice);

    updateTotalPrice();
    let today = new Date().toISOString().split("T")[0];

    document.getElementById("myDate").setAttribute("min", today);
   
</script>


<script src="./JavaScript/Script.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>





