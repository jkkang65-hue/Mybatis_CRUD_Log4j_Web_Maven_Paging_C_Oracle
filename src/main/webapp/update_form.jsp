<%@ page language="java" contentType="text/html; charset=UTF-8"	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<script type="text/javascript" src="./js/script.js"></script>

<a href=personServlet.do>[list]</a> <a href=insert_form.html>[insert]</a><br>
---------------------------------<br>

<form method="post" name="writeform" action="updatePro.do" onsubmit="return writeSave()">
<input type="hidden" name="id" value="${person.id}">
	<table>
		<tr>
			<td colspan=2><b>@ Update</b></td>
		</tr>
		<tr>
			<td align="right">이름 :</td>
			<td>
				<input type="text" size="10" maxlength="10" name="name" value="${person.name}">
			</td>
		</tr>
		<tr>
			<td align="right">성 별 :</td>
			<td>
				<select name="sex">
					<option value="남자" <c:if test="${person.sex == '남자'}">selected</c:if>>남자</option>
					<option value="여자" <c:if test="${person.sex == '여자'}">selected</c:if>>여자</option>
				</select>
         	</td>
		</tr>
		<tr>
			<td align="right">나 이 :</td>
			<td>
				<input type="text" size="3" maxlength="3" name="age" value="${person.age}">
         	</td>
		</tr>	
		<tr>
			<td>
			</td>
		</tr>		
		<tr>
		    <td colspan=2 align="center"> 
      			<input type="submit" value="수정" onclick="document.location.href='updatePro.do%>'">
			</td>
		</tr>
	</table>
</form>
