<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<%-- <%@ page import="java.util.List" %> --%>
<%-- <%@ page import="com.vo.Person" %> --%>
<%-- <%@ page import="com.dao.PersonDao" %> --%>
<%-- <%@ page import="com.mybatis.MyBatisConnectionFactory" %> --%>

<%-- <% request.setCharacterEncoding("utf-8");%> --%>

<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>list_jstl_paging.jsp</title>

<script type="text/javascript" src="./js/script.js"></script>
</head>

<body>

	<a href=personServlet.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
	------------------------------------------------------------------<br>
	<b>@ List</b><br><br>

recordsPerPage(게시글 수) = ${paging.recordsPerPage}<br>
firstPageNo(첫번째 페이지 번호) = ${paging.firstPageNo}<br>
prevPageNo(이전 페이지 번호) = ${paging.prevPageNo}<br>
startPageNo(시작 페이지) = ${paging.startPageNo}<br>
currentPageNo(현재 페이지 번호) = ${paging.currentPageNo}<br>
endPageNo(끝 페이지) = ${paging.endPageNo}<br>
nextPageNo(다음 페이지 번호) = ${paging.nextPageNo}<br>
finalPageNo(마지막 페이지 번호) = ${paging.finalPageNo}<br>
numberOfRecords(총 레코드갯수) = ${paging.numberOfRecords}<br>
sizeOfPage = ${paging.sizeOfPage }<br>
		
<br>
<br>

<!--  Total records -->
<table border=0 width=400>
	<tr>
		<td align=left>
			<select onChange="window.location.href='personServlet.do?lines=' + this.options[this.selectedIndex].value;">
				<option value=3<c:if test="${paging.recordsPerPage == 3}"> selected</c:if>>3개 보기</option>
				<option value=5<c:if test="${paging.recordsPerPage == 5}"> selected</c:if>>5개 보기</option>
				<option value=10<c:if test="${paging.recordsPerPage == 10}"> selected</c:if>>10개 보기</option>
				<option value=20<c:if test="${paging.recordsPerPage == 20}"> selected</c:if>>20개 보기</option>
			</select>
		</td>
	
		<td align=right>총 ${paging.numberOfRecords} 개</td>
	</tr>
</table>

<table border=1 width=400>
	<tr>
		<th>#</th>
		<th>Name</th>
		<th>Sex</th>
		<th>Age</th>
	</tr>
<%-- 	<c:forEach var="person" items="${personList}"> --%>
	<c:forEach var="person" items="${personList}" varStatus="index">
	<tr>
		<td align=middle>${(paging.currentPageNo - 1) * paging.recordsPerPage + index.count}</td>
		<td align=middle><a href=content.do?id=${person.id}>${person.name}</a></td>
		<td align=middle>${person.sex}</td>
		<td align=middle>${person.age}</td>
	</tr>
	</c:forEach>	
</table>

<!-- Paging -->
<table border='0' width='400'>
	<tr>
		<td align='right'>
			<jsp:include page="paging.jsp" flush="true">
				<jsp:param name="recordsPerPage" value="${paging.recordsPerPage}" />
				<jsp:param name="sortItem" value="${sortItem}" />
				<jsp:param name="sortMethod" value="${sortMethod}" />
				<jsp:param name="cri" value="${cri}" />
				
			    <jsp:param name="firstPageNo" value="${paging.firstPageNo}" />
			    <jsp:param name="prevPageNo" value="${paging.prevPageNo}" />
			    <jsp:param name="startPageNo" value="${paging.startPageNo}" />
			    <jsp:param name="currentPageNo" value="${paging.currentPageNo}" />
			    <jsp:param name="endPageNo" value="${paging.endPageNo}" />
			    <jsp:param name="nextPageNo" value="${paging.nextPageNo}" />
			    <jsp:param name="finalPageNo" value="${paging.finalPageNo}" />
			</jsp:include>
		</td>
	</tr>
</table>

</body>
</html>