package com.luchito.dao;
import com.luchito.config.Conexion;
import java.sql.*;
import java.util.*;
import java.math.BigDecimal;
public class AdminDAO {
 public List<Map<String,Object>> consultar(String vista) throws SQLException {
  String sql = switch(vista) {
   case "productos" -> "SELECT id_producto,nombre,descripcion,precio,stock,disponible,activo FROM producto ORDER BY activo DESC,id_producto";
   case "clientes" -> "SELECT id_cliente,nombre,telefono,direccion FROM cliente ORDER BY id_cliente DESC";
   case "dias" -> "SELECT DATE(fecha) dia,COUNT(*) pedidos,SUM(total) total FROM pedido WHERE fecha >= CURRENT_DATE - INTERVAL 6 DAY GROUP BY DATE(fecha) ORDER BY dia";
   default -> "SELECT COUNT(CASE WHEN DATE(fecha)=CURRENT_DATE THEN 1 END) hoy,COALESCE(SUM(CASE WHEN DATE(fecha)=CURRENT_DATE THEN total ELSE 0 END),0) importe,COUNT(CASE WHEN estado <> 'Entregado' THEN 1 END) pendientes,(SELECT COUNT(*) FROM producto WHERE activo=1) activos FROM pedido";
  };
  try(Connection c=Conexion.conectar(); PreparedStatement p=c.prepareStatement(sql); ResultSet r=p.executeQuery()) {
   List<Map<String,Object>> rows=new ArrayList<>(); ResultSetMetaData m=r.getMetaData();
   while(r.next()){Map<String,Object> row=new LinkedHashMap<>(); for(int i=1;i<=m.getColumnCount();i++) row.put(m.getColumnLabel(i),r.getObject(i)); rows.add(row);} return rows;
  }
 }
 public void guardar(int id,int creador,String nombre,String descripcion,BigDecimal precio,int stock,boolean disponible,boolean activo) throws SQLException {
  String sql=id==0?"INSERT INTO producto(nombre,descripcion,precio,stock,disponible,activo,id_usuario_creador) VALUES(?,?,?,?,?,?,?)":"UPDATE producto SET nombre=?,descripcion=?,precio=?,stock=?,disponible=?,activo=? WHERE id_producto=?";
  try(Connection c=Conexion.conectar(); PreparedStatement p=c.prepareStatement(sql)){p.setString(1,nombre);p.setString(2,descripcion);p.setBigDecimal(3,precio);p.setInt(4,stock);p.setBoolean(5,disponible);p.setBoolean(6,activo);p.setInt(7,id==0?creador:id);p.executeUpdate();}
 }
}
