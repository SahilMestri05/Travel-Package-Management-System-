<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<c:if test="${param.success == 1}">
    <<div class="alert alert-success text-center m-3 shadow">
        Booking Confirmed Successfully!
    </div>
</c:if>

<%
HttpSession sessionObj = request.getSession(false);
if (sessionObj == null || sessionObj.getAttribute("user") == null) {
    response.sendRedirect("Homepage.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Account</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    min-height:100vh;
    background:
        linear-gradient(rgba(0,0,0,0.45), rgba(0,0,0,0.55)),
        url("./Images/Background/User_account.jpg");
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

/* Glass Card */
.profile-card{
    border-radius:18px;
    background:rgba(255,255,255,0.9);
    backdrop-filter: blur(8px);
    border:1px solid rgba(255,255,255,0.4);
}

/* Avatar */
.avatar{
    width:90px;
    height:90px;
    border-radius:50%;
    background:linear-gradient(135deg,#0d6efd,#00c6ff);
    color:#fff;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:30px;
    font-weight:600;
    margin:auto;
    box-shadow:0 4px 15px rgba(0,0,0,0.2);
}

/* Table */
.table{
    background:#fff;
    border-radius:12px;
    overflow:hidden;
}

.table thead{
    background:linear-gradient(135deg,#0d6efd,#3a8bfd);
    color:#fff;
}

.table tbody tr{
    transition:0.2s;
}

.table tbody tr:hover{
    background:#f2f7ff;
}

/* Buttons */
.btn-primary{
    background:linear-gradient(135deg,#0d6efd,#3a8bfd);
    border:none;
    transition:0.2s;
}

.btn-primary:hover{
    transform:translateY(-2px);
    box-shadow:0 4px 12px rgba(0,0,0,0.2);
}

.btn-danger{
    transition:0.2s;
}

.btn-danger:hover{
    transform:translateY(-2px);
    box-shadow:0 4px 12px rgba(0,0,0,0.2);
}

h5{
    color:#fff;
    text-shadow:0 2px 5px rgba(0,0,0,0.4);
}

.alert{
    border-radius:10px;
}

@media(max-width:768px){
    .avatar{
        width:70px;
        height:70px;
        font-size:24px;
    }
}
</style>
</head>

<body>
<br>
			<div class="container py-4">
			
			<div class="row justify-content-center">
			<div class="col-lg-8">
			
			<br><br>
			<!-- PROFILE CARD -->
				<div class="card profile-card shadow-lg p-4 text-center mb-4">
				
					<div class="avatar mb-2">
					${first_name.charAt(0)}${last_name.charAt(0)}
					</div>
				
					<h4 class="mb-1">${first_name} ${last_name}</h4>
					<p class="text-muted mb-2">${email}</p>
					<p class="mb-0"><strong>Phone:</strong> ${phone}</p>
					
				</div>
				
				<!-- BOOKINGS CARD -->
				<div class="card profile-card shadow-lg p-4 mb-4">
				
					<h5 class="mb-3 text-dark text-center">My Bookings</h5>
					
					<c:choose>
					<c:when test="${not empty bookings}">
					
					<div class="table-responsive">
					<table class="table table-bordered table-hover align-middle">
					
					<thead>
						<tr>
						<th>Booking ID</th>
						<th>Package</th>
						<th>Departure Date</th>
						<th>Travelers</th>
						<th>Price</th>
						</tr>
					</thead>
					
					<tbody>
					<c:forEach var="b" items="${bookings}">
						<tr>
						<td>${b.booking_id}</td>
						<td>${b.package_name}</td>
						<td>${b.departure_date}</td>
						<td>${b.travelers}</td>
						<td class="fw-semibold text-success">₹ ${b.price}</td>
						</tr>
						</c:forEach>
					</tbody>
					
					</table>
					</div>
					
					</c:when>
					
					<c:otherwise>
					<div class="alert alert-info text-center">
					No bookings found.
					</div>
					</c:otherwise>
					</c:choose>
					
					</div>
					
				<!-- Buttons -->
				<div class="d-grid gap-2 d-md-flex justify-content-md-center mt-3">
				
					<a href="index.jsp" class="btn btn-primary px-4">
					← Back to Home
					</a>
					
					<a href="Logout" class="btn btn-danger px-4">
					Logout
					</a>
				
				</div>
				
				</div>
				</div>
			</div>

</body>
</html>
