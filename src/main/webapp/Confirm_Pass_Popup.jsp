<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Confirm Password</title>
</head>
<body>
	<div>
		<script type="text/javascript">
		
			if(alert("Confirm Password !" )){
				alert("Check Your Password !!")
			}
			else{
				alert("Please Enter Right Password !!");
				window.location.href=("Register.jsp");
			}
		
		</script>
	
	</div>
</body>
</html>