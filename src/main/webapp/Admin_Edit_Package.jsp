<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
         <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Package</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">

    <style>
        body {
            min-height: 100vh;
            background:
              linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
              url("./Images/Background/Admin-add-package.jpg");
            background-size: cover;
            background-position: center;
            font-family: 'Poppins', sans-serif;
        }

        .luxury-form {
            max-width: 650px;
            margin: 70px auto;
            padding: 40px;
            border-radius: 20px;
            background: rgba(255,255,255,0.12);
            backdrop-filter: blur(14px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
            color: #fff;
        }

        .form-control {
            background: transparent;
            border: none;
            border-bottom: 2px solid rgba(255,255,255,0.5);
            border-radius: 0;
            color: #fff;
        }

        .form-control:focus {
            box-shadow: none;
            border-color: #ffc107;
        }

        .food-horizontal {
            display: flex;
            gap: 25px;
            flex-wrap: wrap;
        }

        .btn-luxury {
            background: linear-gradient(135deg, #ffc107, #ff9800);
            border: none;
            padding: 12px;
            border-radius: 30px;
        }
    </style>
</head>
<body>

<div class="container">
    <div class="luxury-form">
        <h2>Edit Travel Package</h2>

        <form action="Admin_Edit_Package_servlet" method="post" enctype="multipart/form-data">

            <!-- Hidden PID -->
            <input type="hidden" name="pid" value="${pid}">

            <div class="row g-4">

                <!-- Package Name -->
                <div class="col-md-6">
                    <label class="form-label">Package Name :</label>
                    <input type="text" name="package_name" class="form-control"
                           value="${package_name}" required>
                </div>

                <!-- Destinations (Multiple) -->
                <div class="col-md-12">
                    <label class="form-label">Destinations :</label>
                    <div id="destinationContainer">
                        <c:forEach var="city" items="${destinationList}">
                            <input type="text" name="destination"
                                   class="form-control mb-2"
                                   value="${city}" required>
                        </c:forEach>
                    </div>
                    <button type="button" class="btn btn-sm btn-warning mt-2"
                            onclick="addDestinationField()">+ Add Another City</button>
                </div>

                <!-- Duration -->
                <div class="col-md-6">
                    <label class="form-label">Duration (in Days)</label>
                    <input type="number" name="duration" class="form-control"
                           min="1" max="15"
                           value="${duration}" required>
                </div>

                <!-- Hotel -->
                <div class="col-md-6">
                    <label class="form-label">Hotel</label>
                    <select class="form-select" name="hotel" required>
                        <option value="1-star" ${hotel=='1-star'?'selected':''}>1-star</option>
                        <option value="2-star" ${hotel=='2-star'?'selected':''}>2-star</option>
                        <option value="3-star" ${hotel=='3-star'?'selected':''}>3-star</option>
                        <option value="4-star" ${hotel=='4-star'?'selected':''}>4-star</option>
                        <option value="5-star" ${hotel=='5-star'?'selected':''}>5-star</option>
                    </select>
                </div>

                <!-- Food -->
                <div class="col-md-12">
                    <label class="form-label">Food</label>
                    <div class="food-horizontal">
                        <label>
                            <input type="checkbox" name="food" value="Breakfast"
                                   ${food.contains('Breakfast')?'checked':''}> Breakfast
                        </label>
                        <label>
                            <input type="checkbox" name="food" value="Lunch"
                                   ${food.contains('Lunch')?'checked':''}> Lunch
                        </label>
                        <label>
                            <input type="checkbox" name="food" value="Dinner"
                                   ${food.contains('Dinner')?'checked':''}> Dinner
                        </label>
                    </div>
                </div>

                <!-- Activities (Multiple) -->
                <div class="col-md-12">
                    <label class="form-label">Activities :</label>
                    <div id="activityContainer">
                        <c:forEach var="act" items="${activityList}">
                            <div class="row g-2 mb-2">
                                <div class="col-md-8">
                                    <input type="text" name="activity_title"
                                           class="form-control"
                                           value="${act}" required>
                                </div>
                                
                            </div>
                        </c:forEach>
                    </div>
                    <button type="button" class="btn btn-sm btn-warning mt-2"
                            onclick="addActivityField()">+ Add Another Activity</button>
                </div>

                <!-- Price -->
                <div class="col-md-12">
                    <label class="form-label">Price</label>
                    <input type="number" name="price" class="form-control"
                           value="${price}" required>
                </div>

                <!-- Image -->
               <!-- <div class="mb-3">
                    <label class="form-label" >Title / Cover Image</label>
                    <input type="url" class="form-control" value="${imagePath }" name="title_image">
                </div>  -->
                
                 <!-- Show existing image -->
			    <!-- Show existing image -->
				<div class="mb-3">
				    <label>Current Image</label><br>
				    <img src="${pageContext.request.contextPath}/${imagePath}"
				         width="180" height="120"
				         style="border-radius:8px; object-fit:cover;">
				</div>
				
				<!-- Hidden old image path -->
				<input type="hidden" name="oldImage" value="${imagePath}">
				
				<!-- Upload new image -->
				<div class="mb-3">
				    <label>Change Image</label>
				    <input type="file" class="form-control" name="newImage"
				           onchange="validateImageSize(this)">
				</div>

                

                <!-- Button -->
                <div class="col-md-12">
                    <button class="btn btn-luxury w-100" type="submit">
                        Update Package
                    </button>
                </div>

            </div>
        </form>
    </div>
</div>

<script>
    function addDestinationField() {
        let div = document.createElement("input");
        div.type = "text";
        div.name = "destination";
        div.className = "form-control mb-2";
        div.placeholder = "Enter City Name";
        document.getElementById("destinationContainer").appendChild(div);
    }

    function addActivityField() {
        let container = document.getElementById("activityContainer");
        let row = document.createElement("div");
        row.className = "row g-2 mb-2";
        row.innerHTML = `
            <div class="col-md-4">
                <input type="text" name="activity_title" class="form-control" required>
            </div>
            <div class="col-md-8">
                <input type="text" name="activity_desc" class="form-control" required>
            </div>`;
        container.appendChild(row);
    }
    
    
    function validateImageSize(input) {
        if (input.files.length === 0) return;

        const file = input.files[0];
        const maxSize = 5 * 1024 * 1024; // 5MB

        if (file.size > maxSize) {
            alert("Image must be less than 5MB");
            input.value = "";
        }
    }
</script>

</body>
</html>
