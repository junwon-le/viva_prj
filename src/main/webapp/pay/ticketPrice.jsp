<%@page import="kr.co.viva.pay.TicketPriceDTO"%>
<%@page import="kr.co.viva.pay.TicketPriceDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ include file="../include/siteproperty.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VIVA PARK</title>

<%-- <link rel="stylesheet" type="text/css" href="${CommonURL }vivatemplet.css" /> --%>
<script src="https://www.gjw.co.kr/inc/gjw_2024/js/14jquery.min.js"></script>
<link rel="stylesheet" type="text/css"
      href="https://www.gjw.co.kr/inc/gjw_2024/bs/bootstrap.min.css?ver=1763706557">
<script src="https://www.gjw.co.kr/inc/gjw_2024/bs/bootstrap.min.js?ver=1763706557"></script>
<link rel="stylesheet"
      href="https://www.gjw.co.kr/css/gjw_2024/reset.css?ver=1763706557">
<link rel="stylesheet" type="text/css"
      href="https://www.gjw.co.kr/css/gjw_2024/sub.css?ver=1763706557">


<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI"
	crossorigin="anonymous"></script>
<style>
.subWrap { padding: 0; }

/* 미니 메뉴 버튼 건드리지 말것 */
#inner { width: 70%; margin: 0px auto }

#title {
    background-color: #00FF00;
    height: 50px;
    font-size: 60px;
    text-align: center;
    padding: 20px;
}

#miniMenu, .miniMenuSub { display: flex;  margin-top: 3px;}
#miniMenu, .miniMenuSub, .nav-link-mini {
    font-family: 'NotoSansKR', sans-serif !important;
    text-decoration: none !important;
    color: gray;
}

.container {
    height: 400px;
    margin-top: 0px;
}

.nav-link:hover { color: gray; }
.nav-item.dropdown { margin-left: 10px; }
#miniHome { height: 10px; width: 30px; height: 30px; }
.nav-item { list-style: none; }
</style>

<jsp:include page="../include/vivatemplet_css.jsp"></jsp:include>

<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
<script type="text/javascript">
$(function() {
    $("#mainMenu>li").mouseover(function() {
        $(".opensubMenu").slideDown(200);
        $("#subBar").slideDown(200);
        $(".subItems").slideDown(200);
    });

    $(".ticket-container").mouseover(function() {
        $(".opensubMenu").slideUp(200);
        $("#subBar").slideUp(200);
        $(".subItems").slideUp(200);
    });
    $(".header-btns").mouseover(function() {
        $(".subItems").slideUp(200);
        $(".opensubMenu").slideUp(200);
        $("#subBar").slideUp(200);
    });
    $(".close").mouseover(function() {
        $(".subItems").slideUp(200);
        $(".opensubMenu").slideUp(200);
        $("#subBar").slideUp(200);
    });

    $('.hamburger-toggle').on('click', function() {
        $('.hamburger-list').toggleClass('is-open');
        $('.container').toggleClass('isClose');
        $(this).toggleClass('active');
    });
});
</script>

<%
    TicketPriceDAO dao = TicketPriceDAO.getInstance();
    List<TicketPriceDTO> priceList = null;
    try {
        priceList = dao.selectAllTicketPrice();
    } catch(Exception e) {

        e.printStackTrace();
    }
 
    String ticketType="";
    int dailyAdultPrice = 0, dailyTeenAgerPrice = 0, dailyKidsPrice = 0;
    int annualAdultPrice = 0, annualTeenAgerPrice = 0, annualKidsPrice = 0;

    if(priceList != null) {
        for(TicketPriceDTO dto : priceList) {
            if("1".equalsIgnoreCase(dto.getTicketType())) {
                dailyAdultPrice    = dto.getAdultPrice();
                dailyTeenAgerPrice = dto.getTeenAgerPrice();
                dailyKidsPrice     = dto.getKidsPrice();
            } else if("2".equalsIgnoreCase(dto.getTicketType())) {
                annualAdultPrice    = dto.getAdultPrice();
                annualTeenAgerPrice = dto.getTeenAgerPrice();
                annualKidsPrice     = dto.getKidsPrice();
            }
        }
    }

    request.setAttribute("dailyAdultPrice",       dailyAdultPrice);
    request.setAttribute("dailyTeenAgerPrice",    dailyTeenAgerPrice);
    request.setAttribute("dailyKidsPrice",        dailyKidsPrice);
    request.setAttribute("annualAdultPrice",      annualAdultPrice);
    request.setAttribute("annualTeenAgerPrice",   annualTeenAgerPrice);
    request.setAttribute("annualKidsPrice",       annualKidsPrice);
%>

<title>티켓 요금</title>
<style>
    .ticket-container {
        width: 100%;
        max-width: 1200px;
        margin: 0 auto;
        padding: 20px 20px;
        font-family: sans-serif; 
        color: #333;
         min-height: calc(100vh - 400px);
    }
    
     @media (max-width: 1329px) {
     
     .ticket-container {
     	min-height: calc(100vh - 200px);
     	}
     }
     
     @media (min-width: 1329px) {
     
     .ticket-container {
     	min-height: calc(100vh - 340px);
     	}
     }
     @media (max-width: 1329px) {
     
     #miniMenu {
     	display: none;
     	}
     }
     
     
     
    
     
     
    .page-title { text-align: center; margin-bottom: 40px; }
    .page-title h1 { font-size: 36px; font-weight: bold; margin-bottom: 10px; }
    .page-title h3 { font-size: 20px; font-weight: normal; margin-bottom: 20px; }

    .title-divider {
        width: 100%;
        height: 3px;
        background-color: #ff6b00; 
        margin-bottom: 100px;
        border: none;
    }

    .ticket-cards-wrapper {
        display: flex;
        justify-content: center;
        gap: 40px; 
        flex-wrap: wrap; 
    }

    .ticket-card {
        flex: 1;
        max-width: 450px;
        min-width: 300px;
        border: 1px solid #e0e0e0;
        border-radius: 15px; 
        padding: 40px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.05); 
        background-color: #fff;
    }

    .card-title { text-align: center; font-size: 24px; font-weight: bold; margin-bottom: 40px; }

    .price-list { list-style: none; padding: 0; margin: 0; }

    .price-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 0;
        border-bottom: 1px solid #f0f0f0; 
        font-size: 18px;
    }

    .price-item:last-child { border-bottom: none; }
    .label { font-weight: 500; color: #555; }
    .price { font-weight: bold; color: #000; }

    @media (max-width: 768px) {
        .ticket-cards-wrapper { flex-direction: column; align-items: center; }
        .ticket-card { width: 100%; }
    }
    
    

</style>
<jsp:include page="../include/vivatemplet_css.jsp"></jsp:include>
</head>

<body>
    <div id="closetop"></div>
    <div id="header">
        <jsp:include page="../include/header.jsp"></jsp:include>
    </div>
    <jsp:include page="../include/hamberger.jsp"></jsp:include>

    <!-- 미니 메뉴바 시작 -->
    <div id="inner">
    
    	
        <div style="height: 110px"></div>
        <div id="miniMenu" style="margin: 0px auto; height: 30px; margin-top: 20px;">
            <div>
                <a href="${CommonURL}/main/mainPg_Include.jsp"><svg width="12" height="12" viewBox="0 0 20 20" fill="none" xmlns="http://www.w3.org/2000/svg">
												<path fill-rule="evenodd" clip-rule="evenodd" d="M2.68299 8.40241C2.24896 8.78218 2 9.33084 2 9.90756V16C2 17.1046 2.89543 18 4 18H16C17.1046 18 18 17.1046 18 16V9.90756C18 9.33084 17.751 8.78218 17.317 8.40241L11.9755 3.7286C10.8444 2.73891 9.15557 2.7389 8.02449 3.7286L2.68299 8.40241ZM10 12C8.89543 12 8 12.8955 8 14V18H12V14C12 12.8955 11.1046 12 10 12Z" fill="#495057"></path></svg></a>
				<span style="font-size: 12px; margin-top : 3px;">&nbsp;|&nbsp;</span>
            </div>
            <div class="miniMenuSub">
                <ul style="display:flex">
                    <li class="nav-item dropdown">
                        <a class="nav-link-mini dropdown-toggle" href="#" role="button"
                           data-bs-toggle="dropdown" aria-expanded="false"
                           style="font-weight: normal;"> 이용정보 </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="${CommonURL }/attraction/viva_Attraction_main.jsp">즐길거리</a></li>
                            <li><a class="dropdown-item" href="${CommonURL }/perf/perform.jsp?filter=all">행사</a></li>
                            <li><a class="dropdown-item" href="${CommonURL }/pay/ticketPrice.jsp">요금/예매</a></li>
                            <li><a class="dropdown-item" href="${CommonURL }/info/user_guide2.jsp">이용정보</a></li>
                            <li><a class="dropdown-item" href="${CommonURL }/notice/Notice.jsp">소통서비스</a></li>
                        </ul>
                    </li>

                    <li class="nav-item dropdown">
                        <a class="nav-link-mini dropdown-toggle" href="${CommonURL }/pay/ticketPrice.jsp" role="button"
                           data-bs-toggle="dropdown" aria-expanded="false">
                            <span style="font-weight: bold; color: black">티켓요금</span>
                        </a>
                        <ul class="dropdown-menu">
                            <li><a class="dropdown-item" href="${CommonURL }/pay/ticketPrice.jsp">티켓요금</a></li>
                            <li><a class="dropdown-item" href="${CommonURL }/pay/reserve.jsp">할인/예매</a></li>
                        </ul>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- 미니 메뉴바 끝 -->

    <div class="ticket-container">
        <div class="page-title">
            <h1>티켓요금</h1>
            <h3>이용권</h3>
        </div>

        <div class="ticket-cards-wrapper">
            <!-- 1일 이용권 -->
            <div class="ticket-card">
                <div class="card-title">1일 이용권</div>
                <ul class="price-list">
                    <li class="price-item">
                        <span class="label">어른</span>
                        <span class="price">
                            <fmt:formatNumber value="${dailyAdultPrice}" groupingUsed="true"/>원
                        </span>
                    </li>
                    <li class="price-item">
                        <span class="label">청소년</span>
                        <span class="price">
                            <fmt:formatNumber value="${dailyTeenAgerPrice}" groupingUsed="true"/>원
                        </span>
                    </li>
                    <li class="price-item">
                        <span class="label">어린이</span>
                        <span class="price">
                            <fmt:formatNumber value="${dailyKidsPrice}" groupingUsed="true"/>원
                        </span>
                    </li>
                </ul>
            </div>

            <!-- 연간 이용권 -->
            <div class="ticket-card">
                <div class="card-title">연간 이용권</div>
                <ul class="price-list">
                    <li class="price-item">
                        <span class="label">어른</span>
                        <span class="price">
                            <fmt:formatNumber value="${annualAdultPrice}" groupingUsed="true"/>원
                        </span>
                    </li>
                    <li class="price-item">
                        <span class="label">청소년</span>
                        <span class="price">
                            <fmt:formatNumber value="${annualTeenAgerPrice}" groupingUsed="true"/>원
                        </span>
                    </li>
                    <li class="price-item">
                        <span class="label">어린이</span>
                        <span class="price">
                            <fmt:formatNumber value="${annualKidsPrice}" groupingUsed="true"/>원
                        </span>
                    </li>
                </ul>
            </div>
        </div>
    </div>

    <div id="footer" style="border-bottom: 0px;" >
        <div class="footer-inner">
            <div class="footer-top">
                <img src="${CommonURL}/images/vivaLog.png"
                     alt="VIVA PARK Logo" style="height: 50px;" />
                <div class="footer-menu">
                    <span>비바파크 어트랙션 소개</span>
                    <span>비바파크 소개</span>
                    <span>ESG</span>
                    <span>이용약관</span>
                    <span style="color: #6A35FF">개인정보처리방침</span>
                    <span>영상정보처리기기 운영/관리방침</span>
                    <span>이메일무단수집거부</span>
                    <span>채용안내</span>
                    <span>사업문의</span>
                    <span>언제사용</span>
                    <span>사이트맵</span>
                </div>
            </div>

            <div class="footer-bottom">
                비바파크 어트랙션<br>
                사업장소재지: 충남 아산시 송악면 외암로 200 비바파크 아산랜드 | 대표자: 박정호<br>
                사업자등록번호: 219-85-00014 | 통신판매업신고번호: 아산 제 1532호 | 전화: 1605-2000
            </div>

            <div class="footer-icons"></div>
        </div>
    </div>
</body>
</html>
