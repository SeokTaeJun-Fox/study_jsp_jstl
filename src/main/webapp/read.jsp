<%@page import="org.apache.ibatis.reflection.SystemMetaObject"%>
<%@page import="com.app.vo.ProductVO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>상품 상세 보기</title>
</head>
<body>
   <!-- 
      product -> JSTL로 출력
      productJSON -> JS로 출력
    -->

<%--    <%
      ProductVO product = (ProductVO)request.getAttribute("product");
      System.out.println(product);
   %> --%>
<%--    <table border="1">
      <tr>
         <th>상품번호</th>
         <th>상품명</th>
         <th>상품가격</th>
         <th>상품재고</th>
      </tr>   
      <tr>
         <td><%=product.getId() %></td>
         <td><%=product.getProductName() %></td>
         <td><%=product.getProductPrice() %></td>
         <td><%=product.getProductStock() %></td>
      </tr>
   </table> --%>
   
<%--    <a href="/jstl/update.product?id=<%=product.getId() %>">수정하기</a>   
   <a href="/jstl/delete-ok.product?id=<%=product.getId() %>">삭제하기</a>   --%> 
   
   <!-- jstl  -->
<%-- <table border="1">
      <tr>
         <th>상품번호</th>
         <th>상품명</th>
         <th>상품가격</th>
         <th>상품재고</th>
      </tr>   
      <tr>
         <td>${product.id}</td>
         <td>${product.productName}</td>
         <td>${product.productPrice}</td>
         <td>${product.productStock}</td>
      </tr>
   </table>  --%>
   
   <!-- js -->
   <table border="1">
   </table>
   
   <a href="/jstl/update.product?id=${product.id}">수정하기</a>   
   <a href="/jstl/delete-ok.product?id=${product.id}">삭제하기</a>
</body>
<script>
	const product = JSON.parse(`${productJSON}`);
	const table = document.querySelector("table");
	
	console.log(product);
	
	table.innerHTML += `<tr>
        <th>상품번호</th>
        <th>상품명</th>
        <th>상품가격</th>
        <th>상품재고</th>
     </tr>`
	
	table.innerHTML += (
			"<tr><td>" + product.id + "</td>" +
			"<td>" + product.productName + "</td>" +
			"<td>" + product.productPrice + "</td>" +
			"<td>" + product.productStock + "</td></tr>")

	
</script>
</html>











