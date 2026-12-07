package com.luchito.controller;
import com.luchito.dao.AdminDAO;
import com.luchito.model.Usuario;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;
@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
 private Usuario autorizar(HttpServletRequest r,HttpServletResponse s) throws IOException {
  s.setHeader("Cache-Control","no-store"); HttpSession h=r.getSession(false);
  if(h==null || !(h.getAttribute("usuario") instanceof Usuario u)){s.sendRedirect(r.getContextPath()+"/login");return null;}
  if(!u.isActivo() || !"Administrador".equals(u.getRol())){s.sendError(403);return null;} return u;
 }
 protected void doGet(HttpServletRequest r,HttpServletResponse s) throws IOException,ServletException {
  if(autorizar(r,s)==null)return;
  try {AdminDAO d=new AdminDAO();r.setAttribute("resumen",d.consultar("resumen").get(0));r.setAttribute("productos",d.consultar("productos"));r.setAttribute("clientes",d.consultar("clientes"));r.setAttribute("dias",d.consultar("dias"));r.getRequestDispatcher("/WEB-INF/views/admin.jsp").forward(r,s);}catch(SQLException e){getServletContext().log("Error administrativo",e);s.sendError(503);}
 }
 protected void doPost(HttpServletRequest r,HttpServletResponse s) throws IOException {
  r.setCharacterEncoding("UTF-8");Usuario u=autorizar(r,s);if(u==null)return;
  Object token=r.getSession(false).getAttribute("csrfToken");if(token==null||!token.equals(r.getParameter("csrfToken"))){s.sendError(403);return;}
  try {int id=Integer.parseInt(r.getParameter("id")),stock=Integer.parseInt(r.getParameter("stock"));String n=r.getParameter("nombre").trim(),d=r.getParameter("descripcion").trim();BigDecimal p=new BigDecimal(r.getParameter("precio"));if(id<0||stock<0||n.isEmpty()||n.length()>100||d.isEmpty()||d.length()>500||p.signum()<0||p.scale()>2||p.compareTo(new BigDecimal("99999999.99"))>0)throw new IllegalArgumentException();new AdminDAO().guardar(id,u.getIdUsuario(),n,d,p,stock,"1".equals(r.getParameter("disponible")),"1".equals(r.getParameter("activo")));s.sendRedirect(r.getContextPath()+"/admin?guardado=1#productos");}catch(IllegalArgumentException|NullPointerException e){s.sendError(400,"Datos de producto inválidos");}catch(SQLException e){getServletContext().log("Error al guardar producto",e);s.sendError(503);}
 }
}
