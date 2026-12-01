package com.service;
import java.io.IOException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
@WebServlet("/logout") public class LogoutServlet extends HttpServlet  {
    protected void doGet(HttpServletRequest q,HttpServletResponse r)throws IOException {
        q.getSession().invalidate();
        r.sendRedirect("index.jsp");
    }
}
