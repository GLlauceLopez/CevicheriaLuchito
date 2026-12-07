package com.luchito.controller;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
@WebServlet("/menu")
public class MenuServlet extends HttpServlet {
 @Override protected void doGet(HttpServletRequest request,HttpServletResponse response) throws IOException {
  response.sendRedirect(response.encodeRedirectURL(request.getContextPath()+"/carta.xhtml"));
 }
}
