<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<a href=personServlet.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
---------------------------------<br>

<table>
	<tr>
		<td colspan=2><b>@ Content</b></td>
	</tr>
	<tr>
		<td align="right">Name : </td>
		<td>${person.name}</td>
	</tr>
	<tr>
		<td align="right">Sex : </td>
		<td>${person.sex}</td>
	</tr>
	<tr>
		<td align="right">Age : </td>
		<td>${person.age}</td>
	</tr>
	<tr>
		<td></td>
	</tr>			
	<tr>
		<td align="center"><input type="button" value="수정"
			onclick="document.location.href='updateForm.do?id=${person.id}'">
			<input type="button" value="삭제"
			onclick="document.location.href='delete.do?id=${person.id}'">
		</td>
	</tr>
</table>
