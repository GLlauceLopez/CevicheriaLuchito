package com.luchito.resources;
import com.luchito.dao.PedidoDAO;
import com.luchito.model.*;
import jakarta.json.*;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.*;
import jakarta.servlet.http.*;
import java.util.*;
import java.sql.SQLException;
@Path("pedidos") @Produces(MediaType.APPLICATION_JSON) @Consumes(MediaType.APPLICATION_JSON)
public class PedidoResource {
 @Context HttpServletRequest request;
 private Response error(int status,String mensaje){return Response.status(status).entity(Map.of("error",mensaje)).build();}
 @POST public Response registrar(JsonObject datos){
  try {
   List<ItemCarrito> items=new ArrayList<>();
   for(JsonValue v:datos.getJsonArray("items")){
    JsonObject item=v.asJsonObject(); Producto p=new Producto(); p.setIdProducto(item.getInt("idProducto")); items.add(new ItemCarrito(p,item.getInt("cantidad")));
   }
   HttpSession sesion=request.getSession(false);
   Integer cuenta=null;
   if(sesion!=null && sesion.getAttribute("cuentaId") instanceof Integer id){
    Object token=sesion.getAttribute("csrfToken"); if(token==null || !token.equals(request.getHeader("X-CSRF-Token"))) return error(403,"Token requerido"); cuenta=id;
   }
   int id=new PedidoDAO().registrar(datos.getString("nombre"),datos.getString("telefono"),datos.getString("direccion"),datos.getString("metodoPago"),items,cuenta);
   return Response.status(201).entity(Map.of("idPedido",id,"estado","Recibido")).build();
  } catch(IllegalArgumentException | NullPointerException | ClassCastException e){return error(400,"Datos inválidos o stock insuficiente");} catch(SQLException e){return error(500,"No se pudo registrar el pedido");}
 }
 @PUT @Path("{id}/estado") public Response estado(@PathParam("id") int id,JsonObject datos){
  HttpSession sesion=request.getSession(false);
  if(sesion==null || !(sesion.getAttribute("usuario") instanceof Usuario u) || !u.isActivo() || !"Administrador".equals(u.getRol())) return error(403,"Acceso restringido");
  Object token=sesion.getAttribute("csrfToken"); if(token==null || !token.equals(request.getHeader("X-CSRF-Token"))) return error(403,"Token requerido");
  try { String estado=datos.getString("estado", ""); if(id<=0 || !Set.of("Recibido","En preparación","Listo","Entregado").contains(estado)) return error(400,"Estado o ID inválido");
   if(!new PedidoDAO().actualizarEstado(id,estado)) return error(404,"Pedido no encontrado");
   return Response.ok(Map.of("idPedido",id,"estado",estado)).build();
  } catch(SQLException e){return error(500,"No se pudo actualizar");} catch(RuntimeException e){return error(400,"Datos inválidos");}
 }
}
