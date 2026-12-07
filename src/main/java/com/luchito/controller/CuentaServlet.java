package com.luchito.controller;
import com.luchito.dao.CuentaDAO;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.security.GeneralSecurityException;
import java.util.UUID;
@WebServlet("/cuenta")
public class CuentaServlet extends HttpServlet {
 protected void doGet(HttpServletRequest r,HttpServletResponse s)throws IOException,ServletException{
  s.setHeader("Cache-Control","no-store");HttpSession h=r.getSession();if(h.getAttribute("cuentaToken")==null)h.setAttribute("cuentaToken",UUID.randomUUID().toString());Integer id=(Integer)h.getAttribute("cuentaId");CuentaDAO d=new CuentaDAO();try{if(id!=null){r.setAttribute("perfil",d.consultar("SELECT nombre,telefono,direccion,correo FROM cuenta_cliente WHERE id_cuenta=?",id).get(0));r.setAttribute("pedidos",d.consultar("SELECT p.id_pedido,p.fecha,p.estado,p.total,o.estrellas FROM pedido p JOIN cuenta_pedido cp ON cp.id_pedido=p.id_pedido LEFT JOIN opinion o ON o.id_pedido=p.id_pedido WHERE cp.id_cuenta=? ORDER BY p.id_pedido DESC",id));}r.getRequestDispatcher("/WEB-INF/views/cuenta.jsp").forward(r,s);}catch(SQLException e){getServletContext().log("Cuenta",e);s.sendError(503,"Ejecuta la migración v4");}}
 private String dato(HttpServletRequest r,String k,int max){String v=r.getParameter(k);if(v==null||v.isBlank()||v.trim().length()>max)throw new IllegalArgumentException();return v.trim();}
 protected void doPost(HttpServletRequest r,HttpServletResponse s)throws IOException,ServletException{
  r.setCharacterEncoding("UTF-8");HttpSession h=r.getSession(false);if(h==null||h.getAttribute("cuentaToken")==null||!h.getAttribute("cuentaToken").equals(r.getParameter("token"))){s.sendError(403);return;}Integer id=(Integer)h.getAttribute("cuentaId");CuentaDAO d=new CuentaDAO();try{String a=dato(r,"accion",20);switch(a){case "login": {if(id!=null)throw new IllegalArgumentException();int x=d.login(dato(r,"correo",150),r.getParameter("clave"));if(x==0)throw new IllegalArgumentException();r.changeSessionId();h.setAttribute("cuentaId",x);break;}case "registro":case "perfil": {String n=dato(r,"nombre",100),t=dato(r,"telefono",20),dir=dato(r,"direccion",255);if(!t.matches("[0-9]{9}"))throw new IllegalArgumentException();if(a.equals("registro")){if(id!=null)throw new IllegalArgumentException();String correo=dato(r,"correo",150);if(!correo.matches("[^@\\s]+@[^@\\s]+\\.[^@\\s]+"))throw new IllegalArgumentException();d.registrar(correo,r.getParameter("clave"),n,t,dir);}else{if(id==null)throw new IllegalArgumentException();d.perfil(id,n,t,dir);}break;}case "salir":h.removeAttribute("cuentaId");h.removeAttribute("ultimoPedido");r.changeSessionId();break;case "opinar":{if(id==null)throw new IllegalArgumentException();int e=Integer.parseInt(dato(r,"estrellas",1));if(e<1||e>5)throw new IllegalArgumentException();d.opinar(id,Integer.parseInt(dato(r,"pedido",10)),e,dato(r,"comentario",500));break;}default:throw new IllegalArgumentException();}h.setAttribute("cuentaToken",UUID.randomUUID().toString());s.sendRedirect(r.getContextPath()+"/cuenta?ok=1");}catch(IllegalArgumentException|SQLException|GeneralSecurityException e){r.setAttribute("error","No se pudo completar la operación. Revisa los datos o si el correo ya existe.");doGet(r,s);}}
}
