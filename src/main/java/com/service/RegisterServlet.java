package com.service;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import com.dao.CTMSDAO;
@WebServlet("/register")
public class RegisterServlet extends HttpServlet  {
    protected void doPost(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException {
        boolean ok=new CTMSDAO().register(q.getParameter("name"),q.getParameter("email"),q.getParameter("password"),q.getParameter("phone"));
        if(ok) {
            q.setAttribute("message","Registration successful. Please sign in.");
        }
        else {
            q.setAttribute("error","Registration failed. Email may already exist.");
        }
        q.getRequestDispatcher("register.jsp").forward(q,r);
    }
}
