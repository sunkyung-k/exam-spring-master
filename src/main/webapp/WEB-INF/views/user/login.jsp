<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>로그인</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
html,
body {
    height: 100%;
    background-color: #ddd;
}
.login-wrap {
    display: flex;
    align-items: center;
    justify-content: center;
    height: 100%;
}
.login-area {
    width: 380px;
    padding: 40px 30px;
    background-color: #fff;
    border-radius: 10px;
    box-shadow: 0 6px 18px rgba(0, 0, 0, 0.1);
    text-align: center;
}
.login-area h2 {
    margin-bottom: 25px;
    font-size: 24px;
    font-weight: 600;
    color: #333;
}
.login-area form {
    display: flex;
    flex-direction: column;
    gap: 20px;
}
.ip-wrap {
    display: flex;
    flex-direction: column;
    gap: 15px;
    text-align: left;
}
.ip-item {
    display: flex;
    flex-direction: column;
    gap: 6px;
}
.ip-wrap label {
    font-size: 14px;
    font-weight: 500;
    color: #555;
}
.ip-txt {
    width: 100%;
    height: 40px;
    padding: 8px 12px;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-size: 15px;
    outline: none;
}
.ip-txt:focus {
    border-color: #007bff;
}
.btn-wrap {
    display: flex;
    justify-content: center;
    gap: 12px;
    margin-top: 10px;
}
.btn {
    min-width: 80px;
    height: 36px;
    border: none;
    border-radius: 5px;
    font-size: 16px;
    font-weight: 500;
    color: #fff;
    cursor: pointer;
    text-align: center;
    text-decoration: none;
}
.btn:hover {
	opacity: 0.8;
}
.btn-primary {
    background-color: #007bff;
}
.btn-secondary {
    background-color: #6c757d;
}
</style>
</head>
<body>
<main class="login-wrap">
	<div class="login-area">
		<div>
			<h2 style="text-align:center;">로그인</h2>
	
		    <!-- 로그인 실패 시 alert -->
		    <c:if test="${not empty msg}">
		        <script>
		            alert('${msg}');
		        </script>
		    </c:if>
		
		    <form action="/user/login.do" method="post">
			    <div class="ip-wrap">
			    	<div class="ip-item">
			    		<label for="userId">아이디</label>
			    		<input class="ip-txt" type="text" id="userId" name="userId" required />
			    	</div>
			    	<div class="ip-item">
			    		<label for="passwd">비밀번호</label>
			    		<input class="ip-txt" type="password" id="passwd" name="passwd" required />
			    	</div>
			    </div>
		        <div class="btn-wrap">
		            <button type="submit" class="btn btn-primary">로그인</button>
		        </div>
		    </form>
		</div>
	</div>
</main>
</body>
</html>
