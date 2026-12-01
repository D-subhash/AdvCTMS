package com.service;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dao.CTMSDAO;
import com.model.Player;
@WebServlet("/players") public class PlayerServlet extends HttpServlet  {
    protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        if(!guard(q,r))return;
        CTMSDAO d=new CTMSDAO();
        q.setAttribute("players",d.players());
        q.setAttribute("teams",d.teams());
        q.getRequestDispatcher("players.jsp").forward(q,r);
    }
    protected void doPost(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        if(!guard(q,r))return;
        String action=q.getParameter("action");
        CTMSDAO d=new CTMSDAO();
        if("delete".equals(action)) {
            d.deletePlayer(Integer.parseInt(q.getParameter("id")));
        }
        else {
            Player p=new Player();
            p.setName(q.getParameter("name"));
            p.setAge(Integer.parseInt(q.getParameter("age")));
            p.setRole(q.getParameter("role"));
            p.setBattingStyle(q.getParameter("battingStyle"));
            p.setBowlingStyle(q.getParameter("bowlingStyle"));
            p.setTeamId(Integer.parseInt(q.getParameter("teamId")));
            p.setEmail(q.getParameter("email"));
            p.setPhone(q.getParameter("phone"));
            d.savePlayer(p);
        }
        r.sendRedirect("players");
    }
    private boolean guard(HttpServletRequest q,HttpServletResponse r)throws IOException {
        if(q.getSession(false)==null||q.getSession(false).getAttribute("email")==null) {
            r.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }
}
