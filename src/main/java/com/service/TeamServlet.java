package com.service;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dao.CTMSDAO;
import com.model.Team;
@WebServlet("/teams") public class TeamServlet extends HttpServlet  {
    protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        if(!guard(q,r))return;
        q.setAttribute("teams",new CTMSDAO().teams());
        q.getRequestDispatcher("teams.jsp").forward(q,r);
    }
    protected void doPost(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(!guard(q,r))return;
        CTMSDAO d=new CTMSDAO();
        if("delete".equals(q.getParameter("action")))d.deleteTeam(Integer.parseInt(q.getParameter("id")));
        else {
            Team t=new Team();
            t.setTeamName(q.getParameter("teamName"));
            t.setCity(q.getParameter("city"));
            t.setCoach(q.getParameter("coach"));
            t.setCaptain(q.getParameter("captain"));
            d.saveTeam(t);
        }
        r.sendRedirect("teams");
    }
    private boolean guard(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(q.getSession(false)==null||q.getSession(false).getAttribute("email")==null) {
            r.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }
}
