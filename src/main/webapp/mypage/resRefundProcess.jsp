<%@page import="kr.co.viva.reserveHistory.ReserveHistoryService"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%
boolean flag = false;
try{
	
String temp = request.getParameter("refundNum");
int num = Integer.parseInt(temp);

ReserveHistoryService rhs = ReserveHistoryService.getInstance();
flag = rhs.modifyRefundState(num);


}catch(NumberFormatException nfe){
}

if(flag){
	%>
<script>
alert("취소 되었습니다.");
location.href="ReserveHistory.jsp";
</script>		
	<%
}else{

	}
	%>