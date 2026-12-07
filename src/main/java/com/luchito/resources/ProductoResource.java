package com.luchito.resources;

import com.luchito.dao.ProductoDAO;
import com.luchito.model.Producto;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.PathParam;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import java.sql.SQLException;
import java.util.List;
import java.util.Map;

@Path("productos")
@Produces(MediaType.APPLICATION_JSON)
public class ProductoResource {

    private final ProductoDAO productoDAO = new ProductoDAO();

    @GET
    public Response listarProductos() {
        try {
            List<Producto> productos = productoDAO.listarDisponibles();

            return Response.ok(productos).build();

        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(500)
                    .entity(Map.of("error", "Error al consultar productos"))
                    .build();
        }
    }

    @GET
    @Path("{id}")
    public Response buscarProducto(@PathParam("id") int id) {
        try {
            List<Producto> productos = productoDAO.listarDisponibles();

            for (Producto producto : productos) {
                if (producto.getIdProducto() == id) {
                    return Response.ok(producto).build();
                }
            }

            return Response.status(404)
                    .entity(Map.of("error", "Producto no disponible o no encontrado"))
                    .build();

        } catch (SQLException e) {
            e.printStackTrace();
            return Response.status(500)
                    .entity(Map.of("error", "Error al consultar producto"))
                    .build();
        }
    }
}
