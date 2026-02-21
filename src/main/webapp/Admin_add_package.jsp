<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Package</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500&family=Playfair+Display:wght@600;700&display=swap" rel="stylesheet">

    <style>
        /* Admin add package */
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
            -webkit-backdrop-filter: blur(14px);

            box-shadow: 0 15px 40px rgba(0,0,0,0.4);
            color: #fff;
        }

        .luxury-form h2 {
            font-family: 'Playfair Display', serif;
            text-align: center;
            margin-bottom: 30px;
            letter-spacing: 1px;
        }

        .form-control {
            background: transparent;
            border: none;
            border-bottom: 2px solid rgba(255,255,255,0.5);
            border-radius: 0;
            color: #fff;
            padding-left: 0;
        }

        .form-control::placeholder {
            color: #ddd;
        }

        .form-control:focus {
            background: transparent;
            box-shadow: none;
            border-color: #ffc107;
            color: #fff;
        }

        .form-label {
            font-size: 14px;
            letter-spacing: 0.5px;
            color: #f1f1f1;
        }

        .btn-luxury {
            background: linear-gradient(135deg, #ffc107, #ff9800);
            border: none;
            padding: 12px;
            font-size: 18px;
            font-weight: 500;
            border-radius: 30px;
            color: #000;
        }

        .btn-luxury:hover {
            background: linear-gradient(135deg, #ffb300, #f57c00);
        }
        
        .food-horizontal {
		    display: flex;
		    gap: 25px;
		    flex-wrap: wrap;
		    padding: 5px 5px;
		    border-radius: 12px;
		    
		}
		
		.food-horizontal .food-item {
		    display: flex;
		    align-items: center;
		    gap: 8px;
		    margin: 0;
		}
		
		.food-horizontal .form-check-input {
		    width: 18px;
		    height: 18px;
		    cursor: pointer;
		}
		
		.food-horizontal .form-check-label {
		    color: white;
		    
		    font-size: 18px;
		    cursor: pointer;
		}
    </style>
</head>
<body>

<div class="container">
    <div class="luxury-form">
        <h2>Travel Package Details</h2>

        <form action="Admin_Add_Package"
      method="post"
      enctype="multipart/form-data"
      onsubmit="return validateImageSize()">
            <div class="row g-4">
                <div class="col-md-6">
                    <label class="form-label">Package Name : </label>
                    <input type="text" name="package_name" class="form-control" placeholder="Enter Package Name" required>
                </div>
                 
                <!-- <div class="col-md-6">
                    <label class="form-label">Destinations :</label>
                    <input type="text" name="destination" class="form-control" placeholder="Enter Destinations cities" required>
                </div> -->
                
                <div class="col-md-12">
				    <label class="form-label">Destinations :</label>
				
				    <div id="destinationContainer">
				        <input type="text" name="destination" class="form-control mb-2" placeholder="Enter City Name" required>
				    </div>
				
				    <button type="button" class="btn btn-sm btn-warning mt-2" onclick="addDestinationField()">
				        + Add Another City
				    </button>
				</div>
               
		      <!-- ----------------------------------- -->

                <div class="col-md-6">
                    <label class="form-label">Duration(in Days)</label>
                    <input type="number" name="duration" class="form-control" 
                     min="1" max="15"
                     placeholder="Trip Duration " required>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Hotel</label>
                    <select class="form-select" name="hotel" required>
			          <option disabled selected>Choose Hotel Type</option>
			         <option value="1-star">1-star</option>
			          <option value="2-star">2-star</option>
			          <option value="3-star">3-star</option>
			          <option value="4-star">4-star</option>
			          <option value="5-star">5-star</option>
			        </select>
                    <!-- <input type="text" name="hotel" class="form-control" placeholder="Enter Hotel(e.g 4-star)"> -->
                    
                </div>
                
                  

                <div class="col-md-12">
				    <label class="form-label">Food</label>
				
				    <div class="food-horizontal mt-2">
				        <div class="form-check food-item">
				            <input class="form-check-input" type="checkbox" name="food" value="Breakfast" id="foodBreakfast">
				            <label class="form-check-label" for="foodBreakfast">Breakfast</label>
				        </div>
				
				        <div class="form-check food-item">
				            <input class="form-check-input" type="checkbox" name="food" value="Lunch" id="foodLunch">
				            <label class="form-check-label" for="foodLunch">Lunch</label>
				        </div>
				
				        <div class="form-check food-item">
				            <input class="form-check-input" type="checkbox" name="food" value="Dinner" id="foodDinner">
				            <label class="form-check-label" for="foodDinner">Dinner</label>
				        </div>
				    </div>
				</div>
				                
				               
                

                <!--  <div class="col-md-12">
                    <label class="form-label">Activities</label>
                    <textarea class="form-control" name="activities" rows="3" placeholder="1. Explore Royal Forts : Amer Fort (Jaipur),Mehrangarh Fort (Jodhpur), Jaisalmer Fort,Chittorgarh Fort etc.

2.Thrilling Desert Adventures : Camel Safari (Jaisalmer & Bikaner), Jeep Safari in Thar Desert,Desert Camping under starlit sky,Dune Bashing etc.

3. Temples to Visit in Rajasthan : Brahma Temple , Dilwara Jain Temples , Ranakpur Jain Temple etc." required></textarea>
                </div>  -->
                
                <div class="col-md-12">
				    <label class="form-label">Activities :</label>
				
				    <div id="activityContainer">
				
				        <div class="row g-2 mb-2 activityRow">
				            <div class="col-md-4">
				            	<label class="form-label">Title :</label>
				                <input type="text" name="activity_title" class="form-control"
				                    placeholder="(Ex: Explore Royal Forts)" required>
				            </div>
				
				            <div class="col-md-8">
				            	<label class="form-label">Description :</label>
				                <input type="text" name="activity_desc" class="form-control"
				                    placeholder="(Ex: Amer Fort, Mehrangarh Fort...)" required>
				            </div>
				        </div>
				
				    </div>
				
				    <button type="button" class="btn btn-sm btn-warning mt-2" onclick="addActivityField()">
				        + Add Another Activity
				    </button>
				</div>
				                
            
                <div class="col-md-12">
                    <label class="form-label">Price</label>
                    <input type="number" name="price" class="form-control" placeholder="Enter Price " required>
                </div>
				
				      <!-- Title / Cover Image -->
			      <div class="mb-3">
			        <label class="form-label fw-semibold">
			          Title / Cover Image <span style="color: red">*</span>
			        </label>
			        <input
			          type="file"
			          class="form-control"
			          name="title_image"
			          required />
			      </div>
				
                <div class="col-md-12">
                    <div class="d-grid mt-3">
                        <button class="btn btn-luxury" type="submit" name="save">Save Package</button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>

<script>
    function addDestinationField() {
        let container = document.getElementById("destinationContainer");

        let input = document.createElement("input");
        input.type = "text";
        input.name = "destination";   // SAME NAME for multiple values
        input.className = "form-control mb-2";
        input.placeholder = "Enter City Name";
        input.required = true;

        container.appendChild(input);
    }
    
    function addActivityField() {
        let container = document.getElementById("activityContainer");

        let div = document.createElement("div");
        div.className = "row g-2 mb-2 activityRow";

        div.innerHTML = `
            <div class="col-md-4">
                <input type="text" name="activity_title" class="form-control"
                    placeholder="Activity Title" required>
            </div>

            <div class="col-md-8">
                <input type="text" name="activity_desc" class="form-control"
                    placeholder="Activity Description" required>
            </div>
        `;

        container.appendChild(div);
    }
    
    
    function validateImageSize() {
        const fileInput = document.querySelector('input[name="title_image"]');
        const file = fileInput.files[0];

        if (!file) return true;   // allow if no file (required already handles)

        const maxSizeMB = 5;                 // SAME AS SERVLET LIMIT
        const maxSizeBytes = maxSizeMB * 1024 * 1024;

        if (file.size > maxSizeBytes) {
            alert("Image must be less than " + maxSizeMB + " MB");
            fileInput.value = "";            // clear file
            return false;                    // stop form submit
        }
        return true;
    }

</script>
</body>
</html>
