<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Login | CTMS
  </title>
  <link href="${pageContext.request.contextPath}/assets/style.css" rel="stylesheet"/>
 </head>
 <body class="auth-bg">
  <div class="auth-card">
   <a class="brand" href="index.jsp">
    <span class="brand-mark">
     🏏
    </span>
    CRICKETHUB
   </a>
   <h1>
    Welcome back
   </h1>
   <p>
    Sign in to manage your cricket experience.
   </p>
   <% if(request.getAttribute("error")!=null){ %>
   <div class="notice error">
    <%=request.getAttribute("error")%>
   </div>
   <% } %>
   <form action="login" method="post">
    <label>
     Email address
    </label>
    <input name="email" placeholder="you@example.com" required="" type="email"/>
    <label>
     Password
    </label>
    <input name="password" placeholder="Enter password" required="" type="password"/>
    <button class="btn">
     Sign in &rarr;
    </button>
   </form>
   <p style="text-align:center;margin-top:22px">
    New to CricketHub?
    <a href="register.jsp" style="color:#16875b;font-weight:700">
     Create account
    </a>
   </p>
   <p style="text-align:center">
    <a class="muted" href="index.jsp">
     &larr; Back to home
    </a>
   </p>
   <div class="notice">
    Demo admin: admin@ctms.com / admin123
   </div>
  </div>
 </body>
</html>
