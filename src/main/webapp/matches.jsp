<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Matches | CTMS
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
    FIXTURE DESK
   </div>
   <h1>
    Match management
   </h1>
   <p>
    Schedule matches and record match outcomes.
   </p>
  </section>
  <div class="wrap columns">
   <div class="form-card">
    <h2>
     ＋ Schedule a match
    </h2>
    <form action="matches" method="post">
     <label>
      Tournament
     </label>
     <select name="tournamentId" required="">
      <c:forEach items="${tournaments}" var="t">
       <option value="${t.id}">
        ${t.tournamentName}
       </option>
      </c:forEach>
     </select>
     <label>
      Team one
     </label>
     <select name="teamOne" required="">
      <c:forEach items="${teams}" var="t">
       <option value="${t.id}">
        ${t.teamName}
       </option>
      </c:forEach>
     </select>
     <label>
      Team two
     </label>
     <select name="teamTwo" required="">
      <c:forEach items="${teams}" var="t">
       <option value="${t.id}">
        ${t.teamName}
       </option>
      </c:forEach>
     </select>
     <label>
      Match date
     </label>
     <input name="matchDate" required="" type="date"/>
     <label>
      Venue
     </label>
     <input name="venue" required=""/>
     <label>
      Result / notes
     </label>
     <input name="result" placeholder="To be played"/>
     <label>
      Status
     </label>
     <select name="status">
      <option>
       Scheduled
      </option>
      <option>
       Live
      </option>
      <option>
       Completed
      </option>
     </select>
     <button class="btn">
      Save fixture
     </button>
    </form>
   </div>
   <div class="panel" style="margin-top:0">
    <h2 class="section-title">
     Match fixtures
    </h2>
    <table>
     <tr>
      <th>
       Tournament
      </th>
      <th>
       Fixture
      </th>
      <th>
       Date
      </th>
      <th>
       Venue
      </th>
      <th>
       Status
      </th>
      <th>
       Action
      </th>
     </tr>
     <c:forEach items="${matches}" var="m">
      <tr>
       <td>
        ${m.tournamentName}
       </td>
       <td>
        <b>
         ${m.teamOneName}
        </b>
        <br/>
        vs
        <br/>
        <b>
         ${m.teamTwoName}
        </b>
       </td>
       <td>
        ${m.matchDate}
       </td>
       <td>
        ${m.venue}
       </td>
       <td>
        <span class="pill">
         ${m.status}
        </span>
        <br/>
        ${m.result}
       </td>
       <td>
        <form action="matches" method="post" onsubmit="return confirm('Delete fixture?')">
         <input name="action" type="hidden" value="delete"/>
         <input name="id" type="hidden" value="${m.id}"/>
         <button class="delete" style="background:none;border:0">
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
