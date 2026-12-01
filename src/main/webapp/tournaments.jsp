<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Tournaments | CTMS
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
    COMPETITION CENTER
   </div>
   <h1>
    Tournament management
   </h1>
   <p>
    Set up tournament details, dates, formats and status.
   </p>
  </section>
  <div class="wrap columns">
   <div class="form-card">
    <h2>
     ＋ New tournament
    </h2>
    <form action="tournaments" method="post">
     <label>
      Tournament name
     </label>
     <input name="tournamentName" placeholder="e.g. Summer Premier League" required=""/>
     <label>
      Venue
     </label>
     <input name="venue" required=""/>
     <label>
      Start date
     </label>
     <input name="startDate" required="" type="date"/>
     <label>
      End date
     </label>
     <input name="endDate" required="" type="date"/>
     <label>
      Format
     </label>
     <select name="format">
      <option>
       T20
      </option>
      <option>
       ODI
      </option>
      <option>
       Test
      </option>
      <option>
       T10
      </option>
     </select>
     <label>
      Status
     </label>
     <select name="status">
      <option>
       Upcoming
      </option>
      <option>
       Ongoing
      </option>
      <option>
       Completed
      </option>
     </select>
     <button class="btn">
      Create tournament
     </button>
    </form>
   </div>
   <div class="panel" style="margin-top:0">
    <h2 class="section-title">
     Tournament list
    </h2>
    <table>
     <tr>
      <th>
       Tournament
      </th>
      <th>
       Format
      </th>
      <th>
       Dates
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
     <c:forEach items="${tournaments}" var="t">
      <tr>
       <td>
        <b>
         ${t.tournamentName}
        </b>
       </td>
       <td>
        ${t.format}
       </td>
       <td>
        ${t.startDate}
        <br/>
        ${t.endDate}
       </td>
       <td>
        ${t.venue}
       </td>
       <td>
        <span class="pill">
         ${t.status}
        </span>
       </td>
       <td>
        <form action="tournaments" method="post" onsubmit="return confirm('Delete tournament?')">
         <input name="action" type="hidden" value="delete"/>
         <input name="id" type="hidden" value="${t.id}"/>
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
