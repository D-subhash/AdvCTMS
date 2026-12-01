<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Dashboard | CTMS
  </title>
  <link href="${pageContext.request.contextPath}/assets/style.css" rel="stylesheet"/>
 </head>
 <body>
  <header class="topbar">
   <a class="brand" href="index.jsp">
    <span class="brand-mark">
     🏏
    </span>
    CRICKET
    <span style="color:#b8f36b">
     HUB
    </span>
   </a>
   <nav class="nav">
    <a href="dashboard">
     Dashboard
    </a>
    <a href="players">
     Players
    </a>
    <a href="teams">
     Teams
    </a>
    <a href="tournaments">
     Tournaments
    </a>
    <a href="matches">
     Matches
    </a>
    <a class="nav-cta" href="logout">
     Logout
    </a>
   </nav>
  </header>
  <% if(session.getAttribute("email")==null){response.sendRedirect("login.jsp");return;} %>
  <section class="page-head">
   <div class="eyebrow">
    CONTROL CENTER
   </div>
   <h1>
    Welcome to your dashboard
   </h1>
   <p>
    Good to see you, <%=session.getAttribute("email")%>. Here's your tournament overview.
   </p>
  </section>
  <div class="wrap">
   <div class="grid">
    <div class="stat">
     <small>
      REGISTERED PLAYERS
     </small>
     <strong>
      ${playerCount}
     </strong>
     <span class="symbol">
      👤
     </span>
    </div>
    <div class="stat">
     <small>
      ACTIVE TEAMS
     </small>
     <strong>
      ${teamCount}
     </strong>
     <span class="symbol">
      🛡️
     </span>
    </div>
    <div class="stat">
     <small>
      TOURNAMENTS
     </small>
     <strong>
      ${tournamentCount}
     </strong>
     <span class="symbol">
      🏆
     </span>
    </div>
    <div class="stat">
     <small>
      MATCH FIXTURES
     </small>
     <strong>
      ${matchCount}
     </strong>
     <span class="symbol">
      🏏
     </span>
    </div>
   </div>
   <div class="panel">
    <div class="panel-head">
     <div>
      <h2 class="section-title">
       Quick actions
      </h2>
      <p class="muted">
       Choose what you want to manage.
      </p>
     </div>
    </div>
    <div class="grid">
     <a class="stat" href="players">
      <span class="symbol">
       👥
      </span>
      <strong>
       Players
      </strong>
      <small>
       Manage squad profiles &rarr;
      </small>
     </a>
     <a class="stat" href="teams">
      <span class="symbol">
       🛡️
      </span>
      <strong>
       Teams
      </strong>
      <small>
       Create and view teams &rarr;
      </small>
     </a>
     <a class="stat" href="tournaments">
      <span class="symbol">
       🏆
      </span>
      <strong>
       Tournaments
      </strong>
      <small>
       Manage competitions &rarr;
      </small>
     </a>
     <a class="stat" href="matches">
      <span class="symbol">
       📅
      </span>
      <strong>
       Matches
      </strong>
      <small>
       Schedule fixtures &rarr;
      </small>
     </a>
    </div>
   </div>
  </div>
  <footer class="footer">
   &copy; 2026 CricketHub &middot; Cricket Tournament Management System
  </footer>
 </body>
</html>
