package com.luchito.controller;
import com.luchito.dao.CuentaDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
@WebServlet("/opiniones") public class OpinionesServlet extends HttpServlet {
 protected void doGet(HttpServletRequest r,HttpServletResponse s)throws IOException,ServletException{try{r.setAttribute("opiniones",new CuentaDAO().consultar("SELECT estrellas,comentario FROM opinion ORDER BY id_pedido DESC LIMIT 50",0));r.getRequestDispatcher("/WEB-INF/views/opiniones.jsp").forward(r,s);}catch(SQLException e){s.sendError(503);}}
}
