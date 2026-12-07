package com.luchito.controller;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    @Override protected void doPost(HttpServletRequest req,HttpServletResponse res) throws IOException {
        HttpSession s=req.getSession(false);
        if(s==null || s.getAttribute("csrfToken")==null || !s.getAttribute("csrfToken").equals(req.getParameter("csrfToken"))) {res.sendError(403);return;}
        s.invalidate();res.sendRedirect(req.getContextPath()+"/");
    }
}