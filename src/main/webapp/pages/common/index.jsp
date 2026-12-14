<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Campus Matching · 홈</title>
<link rel="stylesheet" href="${pageContext.request.contextPath}/assets/cotton/home.css">
<link rel="icon" type="image/png" href="${pageContext.request.contextPath}/assets/cotton/logo.png">
</head>
<body class="cm-home">
<%@ include file="/pages/common/header.jsp"%>
<main class="wrap">
<section class="hero">
  <div class="intro">
    <b class="pin">동덕여대 팀플 매칭</b>
    <c:choose>
      <c:when test="${not empty sessionScope.userName}">
        <h1><c:out value="${sessionScope.userName}"/>님, 반가워요!<br>오늘도 <em>함께</em> 만들어 봐요.</h1>
      </c:when>
      <c:otherwise><h1>좋은 팀과,<br>더 좋은 <em>프로젝트</em>를.</h1></c:otherwise>
    </c:choose>
    <div class="actions">
      <a class="primary" href="${ctx}/projects">프로젝트 찾기　→</a>
      <a class="outline" href="${ctx}/members">팀원 찾기</a>
    </div>
  </div>
  <img class="school" src="${ctx}/assets/cotton/campus.png" alt="목화가 핀 캠퍼스">
</section>
<c:if test="${not empty homeProject}">
  <section class="progress" aria-label="최근 프로젝트">
    <a href="${ctx}/myproject/dashboard?projectId=${homeProjectId}">
      <img src="${ctx}/assets/cotton/book.png" alt=""><small>내 프로젝트 · 작업 공간</small>
      <strong><c:out value="${homeProject.title}"/> ›</strong>
    </a>
    <a href="${ctx}/myproject/todos?projectId=${homeProjectId}">
      <img src="${ctx}/assets/cotton/spool.png" alt="">
      <small>팀 미션　<c:out value="${homeDashboardStats.completedMissionCount}"/> / <c:out value="${homeDashboardStats.missionCount}"/>　·　<c:out value="${homeDashboardStats.missionProgressPercent}"/>%</small>
      <progress aria-label="팀 미션 승인 완료율" max="100" value="${homeDashboardStats.missionProgressPercent}"></progress>
    </a>
    <a href="${ctx}/myproject/todos?projectId=${homeProjectId}">
      <img src="${ctx}/assets/cotton/check.png" alt=""><small>남은 개인 할 일</small>
      <strong><c:out value="${homeRemainingTodoCount}"/>개 ›</strong>
    </a>
    <a href="${ctx}/myproject/schedule?projectId=${homeProjectId}">
      <img src="${ctx}/assets/cotton/calendar.png" alt="">
      <c:choose>
        <c:when test="${homeDashboardStats.hasUpcomingSchedule}">
          <small>다음 팀 일정 · <c:out value="${homeDashboardStats.nextSchedule.whenText}"/></small>
          <strong><c:out value="${homeDashboardStats.nextSchedule.title}"/> ›</strong>
        </c:when>
        <c:otherwise><small>다음 팀 일정</small><strong>예정된 일정 없음 ›</strong></c:otherwise>
      </c:choose>
    </a>
  </section>
  <c:if test="${not empty homeProject.description}"><details><summary>프로젝트 소개</summary><p><c:out value="${homeProject.description}"/></p></details></c:if>
</c:if>
<section class="recommend-section home-recommend-projects" aria-label="프로젝트 추천">
    <div class="section-head">
        <div>
            <h2><img alt="" src="${ctx}/assets/cotton/book.png">추천 프로젝트</h2>
        </div>
        <a href="${pageContext.request.contextPath}/projects">전체 보기 ›</a>
    </div>
    <div class="home-rec-grid">
        <c:forEach var="p" items="${recommendedProjects}" varStatus="loop">
            <article class="home-rec-card home-rec-project-card" tabindex="0" role="link"
                     data-href="${pageContext.request.contextPath}/projects/detail?projectId=${p.projectId}"
                     aria-label="프로젝트 상세 보기: ${fn:escapeXml(p.title)}">
                <div class="home-rec-top">
                    <span class="home-rec-pill tone-${loop.index}"><c:out value="${empty p.categoryName ? '프로젝트' : p.categoryName}"/></span><small class="open">모집 중</small>
                    <form method="post" action="${pageContext.request.contextPath}/projects/scrap">
                        <input type="hidden" name="projectId" value="${p.projectId}" />
                        <button type="submit" class="home-rec-scrap${p.scrapped ? ' on' : ''}"
                                aria-label="프로젝트 스크랩${p.scrapped ? ' 해제' : ''}">
                            <c:choose>
                                <c:when test="${p.scrapped}">
                                    <img src="${pageContext.request.contextPath}/assets/star.png" alt="" width="18" height="18" />
                                </c:when>
                                <c:otherwise>
                                    <img src="${pageContext.request.contextPath}/assets/star-outline.png" alt="" width="18" height="18" />
                                </c:otherwise>
                            </c:choose>
                        </button>
                    </form>
                </div>
                <h3><a href="${pageContext.request.contextPath}/projects/detail?projectId=${p.projectId}"><c:out value="${p.title}" /></a></h3>
                <img class="patch" src="${ctx}/assets/cotton/${loop.first ? 'plane' : (loop.index == 1 ? 'bow' : 'spool')}.png" alt="">
                <p class="home-rec-description"><c:out value="${p.description}" /></p>
                <div class="home-rec-tags">
                    <c:forEach var="tag" items="${p.tags}">
                        <span class="home-rec-tag"><c:out value="${tag}" /></span>
                    </c:forEach>
                </div>
                <div class="home-rec-foot">
                    <span>참여 <c:out value="${p.activeMemberCount}" default="0" /> / <c:out value="${p.maxMembers}" default="-" />명 · <c:out value="${p.recruitmentEndText}" default="-" /> 마감</span>
                    <a href="${pageContext.request.contextPath}/projects/detail?projectId=${p.projectId}">상세 보기 ›</a>
                </div>
            </article>
        </c:forEach>
        <c:if test="${empty recommendedProjects}">
            <p class="muted">현재 모집 중인 프로젝트가 없습니다.</p>
        </c:if>
    </div>
</section>
<section class="recommend-section home-recommend-members" aria-label="팀원 추천">
    <div class="section-head">
        <div>
            <h2><img alt="" src="${ctx}/assets/cotton/flower.png">함께할 팀원</h2>
        </div>
        <a href="${pageContext.request.contextPath}/members">전체 보기 ›</a>
    </div>
    <div class="home-rec-grid">
        <c:forEach var="member" items="${recommendedMembers}">
            <article class="home-rec-card home-rec-member-card">
                <div class="home-rec-member-head">
                    <img class="cm-avatar" alt="" src="${ctx}/assets/cotton/cotton.png" data-cm-user="${member.userId}" data-cm-root="${ctx}"
                         data-cm-photo="/profile/image?userId=${member.userId}">
                    <div class="home-rec-who">
                        <b><c:out value="${member.nickname}" default="닉네임 미설정" /></b>
                        <small><c:out value="${member.desiredPosition}" default="희망 포지션 미설정" /></small>
                    </div>
                    <form method="post" action="${pageContext.request.contextPath}/members/scrap">
                        <input type="hidden" name="userId" value="${member.userId}" />
                        <button type="submit" class="home-rec-scrap${member.scrapped ? ' on' : ''}"
                                aria-label="팀원 스크랩${member.scrapped ? ' 해제' : ''}">
                            <c:choose>
                                <c:when test="${member.scrapped}"><img src="${pageContext.request.contextPath}/assets/star.png" alt="" width="18" height="18" /></c:when>
                                <c:otherwise><img src="${pageContext.request.contextPath}/assets/star-outline.png" alt="" width="18" height="18" /></c:otherwise>
                            </c:choose>
                        </button>
                    </form>
                </div>
                <p class="home-rec-intro">희망 프로젝트: <c:out value="${empty member.desiredProject ? '-' : member.desiredProject}" /></p>
                <div class="home-rec-tags">
                    <c:forEach var="tag" items="${member.tags}">
                        <span class="home-rec-tag">#<c:out value="${tag}" /></span>
                    </c:forEach>
                </div>
                <c:if test="${not empty member.portfolioTitle}">
                    <div class="home-rec-portfolio">
                        <small>공개 대표 포트폴리오</small>
                        <b><c:out value="${member.portfolioTitle}" /></b>
                    </div>
                </c:if>
                <div class="home-rec-actions">
                    <c:choose>
                        <c:when test="${not empty member.portfolioId}">
                            <a class="home-rec-btn home-rec-btn-outline"
                               href="${pageContext.request.contextPath}/portfolios/detail?userId=${member.userId}&amp;portfolioIsMain=true&amp;from=members">포트폴리오 보기</a>
                            <a class="home-rec-btn home-rec-btn-primary"
                               href="${pageContext.request.contextPath}/matching/propose?portfolioId=${member.portfolioId}">팀원 제안</a>
                        </c:when>
                        <c:otherwise>
                            <span class="home-rec-btn home-rec-btn-outline home-rec-disabled">공개 포트폴리오가 없어요</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </article>
        </c:forEach>
        <c:if test="${empty recommendedMembers}">
            <p class="muted">현재 추천할 수 있는 팀원이 없습니다.</p>
        </c:if>
    </div>
    <p class="home-rec-note">팀원 제안은 모집 중인 프로젝트의 팀장에게 제공됩니다.</p>
</section>
</main>
	<%@ include file="/pages/common/footer.jsp"%>
	<script src="${pageContext.request.contextPath}/assets/js/workspace.js"></script>
<script>
document.querySelectorAll('.home-rec-project-card').forEach(function(card) {
    function navigate(event) {
        if (event.target.closest('a, button, form, input')) return;
        window.location.href = card.dataset.href;
    }
    card.addEventListener('click', navigate);
    card.addEventListener('keydown', function(event) {
        if ((event.key === 'Enter' || event.key === ' ') && event.target === card) {
            event.preventDefault();
            window.location.href = card.dataset.href;
        }
    });
});
</script>
</body>
</html>
