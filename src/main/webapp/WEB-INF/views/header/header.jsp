<%@ page language="java" contentType="text/html; charset=UTF-8"  pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
.nav-container {
    display: flex;
    align-items: center;
    justify-content: space-between;
    height: 70px;
    padding: 0 30px;
    margin-bottom: 40px;
    background-color: #1a1a1a;
}
.nav-menu {
    display: flex;
    gap: 20px;
    list-style: none;
}
.nav-item {
    display: flex;
    flex-direction: column;
    align-items: center;
    color: #fff;
}
.nav-link {
    padding: 4px 10px;
    color: #fff;
    text-decoration: none;
}
.nav-link:hover {
    text-decoration: underline;
}
</style>
</head>
<body>
<header>
    <nav>
        <div class="nav-container">
            <ul class="nav-menu">
                <li class="nav-item">
                     <a href="/acc/list.do" class="nav-link">계좌보기</a>
                </li>
            </ul>
            <ul class="nav-menu">
                <li class="nav-item">
                    <c:choose>
					    <%-- 로그인 상태 --%>
					    <c:when test="${not empty loginUser}">
			                <span>${loginUser.userName}님 환영합니다.</span>
			                <a href="/user/logout.do" class="nav-link">로그아웃</a>
			            </c:when>
			            
					    <%-- 미로그인 상태 --%>
					    <c:otherwise>
					        <a href="/user/login.do" class="nav-link">로그인</a>
					    </c:otherwise>
					</c:choose>
                </li>
            </ul>
        </div>
    </nav>
</header>
<script>
    function move(site){
        const menuLinks = document.querySelectorAll('.nav-link');
        menuLinks.forEach(link => {
            link.classList.remove('active');
            id = link.getAttribute('data-page');
            if(site === id) {
                link.classList.add('active');
            }
        });
    }
</script>
</body>
</html>
