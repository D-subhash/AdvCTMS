package com.service;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dao.CTMSDAO;
import com.model.Tournament;
@WebServlet("/tournaments") public class TournamentServlet extends HttpServlet  {
    protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        if(!guard(q,r))return;
        q.setAttribute("tournaments",new CTMSDAO().tournaments());
        q.getRequestDispatcher("tournaments.jsp").forward(q,r);
    }
    protected void doPost(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(!guard(q,r))return;
        CTMSDAO d=new CTMSDAO();
        if("delete".equals(q.getParameter("action")))d.deleteTournament(Integer.parseInt(q.getParameter("id")));
        else {
            Tournament t=new Tournament();
            t.setTournamentName(q.getParameter("tournamentName"));
            t.setVenue(q.getParameter("venue"));
            t.setStartDate(q.getParameter("startDate"));
            t.setEndDate(q.getParameter("endDate"));
            t.setFormat(q.getParameter("format"));
            t.setStatus(q.getParameter("status"));
            d.saveTournament(t);
        }
        r.sendRedirect("tournaments");
    }
    private boolean guard(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(q.getSession(false)==null||q.getSession(false).getAttribute("email")==null) {
            r.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }
}
