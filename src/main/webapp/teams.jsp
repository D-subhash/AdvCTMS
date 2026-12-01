<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Teams | CTMS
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
    SQUAD BUILDER
   </div>
   <h1>
    Team management
   </h1>
   <p>
    Create teams and assign coaches and captains.
   </p>
  </section>
  <div class="wrap columns">
   <div class="form-card">
    <h2>
     ＋ Create a team
    </h2>
    <form action="teams" method="post">
     <label>
      Team name
     </label>
     <input name="teamName" placeholder="e.g. Vijayawada Strikers" required=""/>
     <label>
      City
     </label>
     <input name="city" required=""/>
     <label>
      Coach
     </label>
     <input name="coach"/>
     <label>
      Captain
     </label>
     <input name="captain"/>
     <button class="btn">
      Save team
     </button>
    </form>
   </div>
   <div class="panel" style="margin-top:0">
    <h2 class="section-title">
     All teams
    </h2>
    <table>
     <tr>
      <th>
       Team
      </th>
      <th>
       City
      </th>
      <th>
       Coach
      </th>
      <th>
       Captain
      </th>
      <th>
       Action
      </th>
     </tr>
     <c:forEach items="${teams}" var="t">
      <tr>
       <td>
        <b>
         ${t.teamName}
        </b>
       </td>
       <td>
        ${t.city}
       </td>
       <td>
        ${t.coach}
       </td>
       <td>
        ${t.captain}
       </td>
       <td>
        <form action="teams" method="post" onsubmit="return confirm('Delete this team?')">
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
