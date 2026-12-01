<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Players | CTMS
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
    SQUAD DIRECTORY
   </div>
   <h1>
    Player management
   </h1>
   <p>
    Add players and keep squad information up to date.
   </p>
  </section>
  <div class="wrap columns">
   <div class="form-card">
    <h2>
     ＋ Add a player
    </h2>
    <form action="players" method="post">
     <label>
      Player name
     </label>
     <input name="name" required=""/>
     <label>
      Age
     </label>
     <input max="60" min="10" name="age" required="" type="number"/>
     <label>
      Playing role
     </label>
     <select name="role">
      <option>
       Batter
      </option>
      <option>
       Bowler
      </option>
      <option>
       All-rounder
      </option>
      <option>
       Wicket-keeper
      </option>
     </select>
     <label>
      Batting style
     </label>
     <select name="battingStyle">
      <option>
       Right-hand
      </option>
      <option>
       Left-hand
      </option>
     </select>
     <label>
      Bowling style
     </label>
     <input name="bowlingStyle" placeholder="e.g. Right-arm fast"/>
     <label>
      Team
     </label>
     <select name="teamId">
      <option value="0">
       Not assigned
      </option>
      <c:forEach items="${teams}" var="t">
       <option value="${t.id}">
        ${t.teamName}
       </option>
      </c:forEach>
     </select>
     <label>
      Email
     </label>
     <input name="email" type="email"/>
     <label>
      Phone
     </label>
     <input name="phone"/>
     <button class="btn">
      Save player
     </button>
    </form>
   </div>
   <div class="panel" style="margin-top:0">
    <div class="panel-head">
     <h2 class="section-title">
      Registered players
     </h2>
     <span class="pill">
      ${players.size()} players
     </span>
    </div>
    <table>
     <tr>
      <th>
       Name
      </th>
      <th>
       Role
      </th>
      <th>
       Team
      </th>
      <th>
       Age
      </th>
      <th>
       Action
      </th>
     </tr>
     <c:forEach items="${players}" var="p">
      <tr>
       <td>
        <b>
         ${p.name}
        </b>
        <br/>
        <span class="muted">
         ${p.email}
        </span>
       </td>
       <td>
        ${p.role}
       </td>
       <td>
        ${p.teamName}
       </td>
       <td>
        ${p.age}
       </td>
       <td>
        <form action="players" method="post" onsubmit="return confirm('Delete this player?')">
         <input name="action" type="hidden" value="delete"/>
         <input name="id" type="hidden" value="${p.id}"/>
         <button class="delete" style="background:none;border:0;cursor:pointer">
          Delete
         </button>
        </form>
       </td>
      </tr>
     </c:forEach>
    </table>
   </div>
  </div>
  <footer class="footer">
   &copy; 2026 CricketHub &middot; Cricket Tournament Management System
  </footer>
 </body>
</html>
