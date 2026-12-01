<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
 <head>
  <meta charset="utf-8"/>
  <meta content="width=device-width, initial-scale=1" name="viewport"/>
  <title>
   Register | CTMS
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
    Create your account
   </h1>
   <p>
    Register to be part of the cricket community.
   </p>
   <% if(request.getAttribute("message")!=null){ %>
   <div class="notice">
    <%=request.getAttribute("message")%>
   </div>
   <% } %><% if(request.getAttribute("error")!=null){ %>
   <div class="notice error">
    <%=request.getAttribute("error")%>
   </div>
   <% } %>
   <form action="register" method="post">
    <label>
     Full name
    </label>
    <input name="name" placeholder="Your full name" required=""/>
    <label>
     Email address
    </label>
    <input name="email" placeholder="you@example.com" required="" type="email"/>
    <label>
     Phone number
    </label>
    <input name="phone" pattern="[0-9]{10}" placeholder="10-digit mobile number" required=""/>
    <label>
     Password
    </label>
    <input minlength="6" name="password" placeholder="At least 6 characters" required="" type="password"/>
    <button class="btn">
     Create account &rarr;
    </button>
   </form>
   <p style="text-align:center">
    Already registered?
    <a href="login.jsp" style="color:#16875b;font-weight:700">
     Sign in
    </a>
   </p>
  </div>
 </body>
</html>
