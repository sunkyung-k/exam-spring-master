<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>계좌 리스트</title>
<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}
h2 {
    text-align: center;
}
table {
    width: 100%;
    max-width: 900px;
    margin: 20px auto;
    border-collapse: collapse;
}
th, td {
    padding: 10px 12px;
    font-size: 15px;
    text-align: center;
    border: 1px solid #ddd;
}
th {
    background-color: #f7f7f7;
}
td a {
    color: #007bff;
    text-decoration: none;
}
td a:hover {
    text-decoration: underline;
}
.pagination {
    text-align: center;
    margin: 25px 0;
}
.pagination a {
    margin: 0 5px;
    padding: 6px 12px;
    border: 1px solid #ccc;
    border-radius: 4px;
    font-size: 14px;
    text-decoration: none;
}
.pagination a:hover {
    background-color: #f0f0f0;
}
.pagination a.active {
    background-color: #444;
    color: #fff;
    border-color: #444;
}
.use-yes {
    color: #28a745;
}
.use-no {
    color: #dc3545;
}
</style>
</head>
<body>
<%@ include file="/WEB-INF/views/header/header.jsp" %>
<main>
    <h2>계좌 리스트</h2>
    <table>
        <tr>
            <th>계좌번호</th>
            <th>계좌주</th>
            <th>잔액</th>
            <th>생성일자</th>
            <th>수정일자</th>
            <th>사용여부</th>
        </tr>
        <c:if test="${not empty list}">
            <c:forEach var="acc" items="${list}">
                <tr>
                    <td>
                        <a href="detail.do?accId=${acc.accId}">
                            ${acc.accNumber}
                        </a>
                    </td>
                    <td>${acc.ownerId}</td>
                    <td>${acc.balance}</td>
                    <td>${acc.createDate}</td>
                    <td>
                    	<c:choose>
						    <c:when test="${not empty acc.updateDate}">
						        ${acc.updateDate}
						    </c:when>
						    <c:otherwise></c:otherwise>
						</c:choose>
                    </td>
                    <td>
                        <c:choose>
                            <c:when test="${acc.useYn == 'Y'}">
                                <span class="use-yes">사용</span>
                            </c:when>
                            <c:otherwise>
                                <span class="use-no">미사용</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </c:if>
    </table>

    <!-- 페이지 네비게이션 -->
    <div class="pagination">
        <c:if test="${pageVO.page > 1}">
            <a href="list.do?page=${pageVO.page - 1}&size=${pageVO.size}">이전</a>
        </c:if>

        <c:if test="${not empty list}">
            <c:forEach var="i" begin="1" end="${pageVO.totalPage}">
                <a href="list.do?page=${i}&size=${pageVO.size}"
                   class="${pageVO.page == i ? 'active' : ''}">${i}</a>
            </c:forEach>
        </c:if>

        <c:if test="${pageVO.page < pageVO.totalPage}">
            <a href="list.do?page=${pageVO.page + 1}&size=${pageVO.size}">다음</a>
        </c:if>
    </div>
    
    <!-- 로그인 안하고 접근 할 경우 -->
    <c:if test="${not empty msg}">
	    <script>
	        alert("${msg}");
	        location.href = "/user/login.do";
	    </script>
	</c:if>
	
</main>
</body>
</html>
