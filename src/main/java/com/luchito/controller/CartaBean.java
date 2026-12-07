package com.luchito.controller;
import com.luchito.dao.ProductoDAO;
import com.luchito.model.Producto;
import jakarta.annotation.PostConstruct;
import jakarta.enterprise.context.RequestScoped;
import jakarta.inject.Named;
import jakarta.faces.context.FacesContext;
import jakarta.faces.application.FacesMessage;
import jakarta.servlet.http.HttpSession;
import java.util.*;
@Named @RequestScoped
public class CartaBean {
 private List<Producto> productos = List.of();
 private String token;
 @PostConstruct public void iniciar(){
  var ctx=FacesContext.getCurrentInstance();
  var sesion=(HttpSession)ctx.getExternalContext().getSession(true);
  synchronized(sesion){ if(sesion.getAttribute("csrfToken")==null) sesion.setAttribute("csrfToken",UUID.randomUUID().toString()); token=(String)sesion.getAttribute("csrfToken"); }
  try { productos=new ProductoDAO().listarDisponibles(); } catch(java.sql.SQLException e){ ctx.addMessage(null,new FacesMessage(FacesMessage.SEVERITY_ERROR,"No se pudo consultar la carta",null)); }
 }
 public List<Producto> getProductos(){return productos;}
 public String getToken(){return token;}
}
