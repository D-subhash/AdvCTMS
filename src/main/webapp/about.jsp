<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   About | CTMS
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
    <a href="index.jsp">
     Home
    </a>
    <a href="about.jsp">
     About
    </a>
    <a href="contact.jsp">
     Contact
    </a>
    <a class="nav-cta" href="login.jsp">
     Sign in
    </a>
   </nav>
  </header>
  <section class="page-head">
   <div class="eyebrow">
    OUR MISSION
   </div>
   <h1>
    Made for the love of cricket.
   </h1>
   <p>
    One place to organize the people, teams and fixtures that make the game happen.
   </p>
  </section>
  <div class="wrap">
   <div class="panel">
    <h2 class="section-title">
     About CricketHub
    </h2>
    <p class="muted" style="line-height:1.9">
     Cricket Tournament Management System (CTMS) is designed to simplify tournament administration. It brings player registration, team organization, tournament planning and match scheduling into one connected application. The system follows a Java, Servlet, JSP and MySQL architecture.
    </p>
    <div class="grid">
     <div class="stat">
      <strong>
       01
      </strong>
      <small>
       PLAYER RECORDS
      </small>
     </div>
     <div class="stat">
      <strong>
       02
      </strong>
      <small>
       TEAM SQUADS
      </small>
     </div>
     <div class="stat">
      <strong>
       03
      </strong>
      <small>
       TOURNAMENT PLANNING
      </small>
     </div>
     <div class="stat">
      <strong>
       04
      </strong>
      <small>
       MATCH FIXTURES
      </small>
     </div>
    </div>
   </div>
  </div>
  <footer class="footer">
   &copy; 2026 CricketHub &middot; Cricket Tournament Management System
  </footer>
 </body>
</html>
