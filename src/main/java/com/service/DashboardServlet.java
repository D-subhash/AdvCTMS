package com.service;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dao.CTMSDAO;
@WebServlet("/dashboard") public class DashboardServlet extends HttpServlet  {
    protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        if(q.getSession(false)==null||q.getSession(false).getAttribute("email")==null) {
            r.sendRedirect("login.jsp");
            return;
        }
        CTMSDAO d=new CTMSDAO();
        q.setAttribute("playerCount",d.count("players"));
        q.setAttribute("teamCount",d.count("teams"));
        q.setAttribute("tournamentCount",d.count("tournaments"));
        q.setAttribute("matchCount",d.count("matches"));
        q.getRequestDispatcher("dashboard.jsp").forward(q,r);
    }
}
