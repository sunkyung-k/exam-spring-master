<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>계좌보기 홈</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
.text {
	text-align: center;
}
</style>
</head>
<body>
<%@ include file="/WEB-INF/views/header/header.jsp" %>
<main>
   	<p class="text">${msg}</p>
</main>
</body>
</html>
