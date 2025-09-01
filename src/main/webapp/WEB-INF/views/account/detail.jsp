<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>계좌정보 수정</title>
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
    max-width: 500px;
    margin: 20px auto;
    border-collapse: collapse;
}
th,
td {
    padding: 10px 12px;
    border: 1px solid #ddd;
    font-size: 15px;
}
th {
	width: 120px;
    text-align: right;
    background-color: #f7f7f7;
}
input,
select {
    width: 220px;
    height: 34px;
    padding: 5px 8px;
    font-size: 15px;
    border: 1px solid #ccc;
    border-radius: 5px;
    outline: none;
}input::-webkit-outer-spin-button,
input::-webkit-inner-spin-button {
  -webkit-appearance: none;
  margin: 0;
}
input[type='number'] {
  -moz-appearance: textfield;
}

.btn-wrap {
    display: flex;
    justify-content: center;
    gap: 12px;
    margin: 20px 0;
}
.btn {
    min-width: 80px;
    height: 36px;
    line-height: 36px;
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
    background-color: #848484;
}
</style>
</head>
<body>
<%@ include file="/WEB-INF/views/header/header.jsp" %>
<main>
    <h2>계좌정보 수정</h2>
    <form action="/acc/update.do" method="post">
        <input type="hidden" name="accId" value="${account.accId}"/>
        <table border="1">
            <tr>
                <th>계좌번호</th>
                <td>${account.accNumber}</td>
            </tr>
            <tr>
                <th>잔액</th>
                <td>
                    <input type="number" name="balance" value="${account.balance}" autocomplete="off"/> 원
                </td>
            </tr>
            <tr>
                <th>사용여부</th>
                <td>
                    <select name="useYn">
                        <option value="Y" ${account.useYn == 'Y' ? 'selected' : ''}>사용</option>
                        <option value="N" ${account.useYn == 'N' ? 'selected' : ''}>미사용</option>
                    </select>
                </td>
            </tr>
        </table>
        <div class="btn-wrap">
            <button type="submit" class="btn btn-primary">계좌 수정</button>
            <a href="/acc/list.do" class="btn btn-secondary">취소</a>
        </div>
    </form>
</main>
</body>
</html>
