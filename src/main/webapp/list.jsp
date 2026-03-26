<%@page import="com.app.vo.ProductVO"%>
<%@page import="java.util.List"%>
<%@page import="org.apache.ibatis.reflection.SystemMetaObject"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>상품 목록 페이지</title>
</head>
<body>

<!-- forEach -->
<%-- <c:forEach var="num" begin="1" end="10" step="2">
	<p>${num}</p>
</c:forEach> --%>

<%-- <c:forEach var="item" items="${products}">
	${item.getProductName()}
</c:forEach> --%>

<!-- 코드를 > 텍스트로 변환 -->
<!-- <c:out value="${productDescription}" escapeXml="true"></c:out> -->

<!-- 테이블 화면 출력 -->

<%--
<table border = 1>
<tr>
	<th>상품 id</th>
	<th>상품 이름</th>
	<th>상품 가격</th>
	<th>상품 재고</th>
</tr>
	<c:forEach var="product" items="${products}">
		<tr>
			<td>${product.id}</td>
			<td>
				<a href="/jstl/read.product?id=${product.id}">
					${product.productName}
				</a>
			</td>
			<td>${product.productPrice}</td>
			<td>${product.productStock}</td>
		</tr>
	</c:forEach>
</table>
--%>

<table border = 1 id=list>

</table>

</body>
<script type="text/javascript">
	console.log(JSON.parse(`${products}`));	<%-- `${products}`는 문자열 --%>
	const table = document.querySelector("table");
	const productList = JSON.parse(`${products}`);
	
	table.innerHTML += `<tr>
        <th>상품번호</th>
        <th>상품명</th>
        <th>상품가격</th>
        <th>상품재고</th>
     </tr>`
	
	productList.forEach((product) => {
		table.innerHTML += (
			"<tr><td>" + product.id + "</td>" +		
			"<td><a href=\"/jstl/read.product?id=" + product.id + "\">" + product.productName + "</td>" +		
			"<td>" + product.productPrice + "</td>" +		
			"<td>" + product.productStock + "</td></tr>"	
		)
		
	})
	
	console.log(table);
	table.style.border = "1px solid black"
	
</script>
</html>