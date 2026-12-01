package com.service;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dao.CTMSDAO;
import com.model.Match;
@WebServlet("/matches") public class MatchServlet extends HttpServlet  {
    protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        if(!guard(q,r))return;
        CTMSDAO d=new CTMSDAO();
        q.setAttribute("matches",d.matches());
        q.setAttribute("teams",d.teams());
        q.setAttribute("tournaments",d.tournaments());
        q.getRequestDispatcher("matches.jsp").forward(q,r);
    }
    protected void doPost(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(!guard(q,r))return;
        CTMSDAO d=new CTMSDAO();
        if("delete".equals(q.getParameter("action")))d.deleteMatch(Integer.parseInt(q.getParameter("id")));
        else {
            int teamOne = Integer.parseInt(q.getParameter("teamOne"));
            int teamTwo = Integer.parseInt(q.getParameter("teamTwo"));

            if (teamOne == teamTwo) {
                q.getSession().setAttribute("error", "A match must have two different teams.");
                r.sendRedirect("matches");
                return;
            }

            Match m=new Match();
            m.setTournamentId(Integer.parseInt(q.getParameter("tournamentId")));
            m.setTeamOne(teamOne);
            m.setTeamTwo(teamTwo);
            m.setMatchDate(q.getParameter("matchDate"));
            m.setVenue(q.getParameter("venue"));
            m.setResult(q.getParameter("result"));
            m.setStatus(q.getParameter("status"));
            d.saveMatch(m);
        }
        r.sendRedirect("matches");
    }
    private boolean guard(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(q.getSession(false)==null||q.getSession(false).getAttribute("email")==null) {
            r.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }
}
