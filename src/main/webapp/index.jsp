<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Home | CTMS
  </title>
 <link rel="stylesheet"
      type="text/css"
      href="${pageContext.request.contextPath}/assets/style.css">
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
  <section class="hero">
   <div class="eyebrow">
    One platform. Every match.
   </div>
   <h1>
    Manage the game.
    <br/>
    Celebrate the champions.
   </h1>
   <p>
    Organize cricket tournaments, build teams, register players and keep every match on track &mdash; all from one simple dashboard.
   </p>
   <a class="btn" href="register.jsp">
    Join the tournament &rarr;
   </a>
   <a class="btn secondary" href="login.jsp">
    Admin / User Login
   </a>
  </section>
  <div class="wrap">
   <div class="eyebrow" style="color:#16875b">
    THE PLATFORM
   </div>
   <h2 class="section-title">
    Everything your tournament needs
   </h2>
   <p class="muted">
    A clean, connected workspace for cricket tournament operations.
   </p>
   <div class="grid" style="margin-top:24px">
    <div class="stat">
     <span class="symbol">
      👥
     </span>
     <small>
      PLAYER MANAGEMENT
     </small>
     <strong>
      01
     </strong>
     <p class="muted">
      Register and organize players.
     </p>
    </div>
    <div class="stat">
     <span class="symbol">
      🛡️
     </span>
     <small>
      TEAM MANAGEMENT
     </small>
     <strong>
      02
     </strong>
     <p class="muted">
      Keep squads and captains organized.
     </p>
    </div>
    <div class="stat">
     <span class="symbol">
      🏆
     </span>
     <small>
      TOURNAMENTS
     </small>
     <strong>
      03
     </strong>
     <p class="muted">
      Plan formats, dates and venues.
     </p>
    </div>
    <div class="stat">
     <span class="symbol">
      📅
     </span>
     <small>
      MATCH FIXTURES
     </small>
     <strong>
      04
     </strong>
     <p class="muted">
      Schedule fixtures and update results.
     </p>
    </div>
   </div>
  </div>
  <footer class="footer">
   &copy; 2026 CricketHub &middot; Cricket Tournament Management System
  </footer>
 </body>
</html>
