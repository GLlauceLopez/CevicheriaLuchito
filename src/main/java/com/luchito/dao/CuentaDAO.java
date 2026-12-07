package com.luchito.dao;
import com.luchito.config.Conexion;
import com.luchito.config.Seguridad;
import java.sql.*;
import java.util.*;
import java.security.GeneralSecurityException;
public class CuentaDAO {
 public int login(String correo,String clave) throws SQLException,GeneralSecurityException {
  try(Connection c=Conexion.conectar(); PreparedStatement p=c.prepareStatement("SELECT id_cuenta,clave_hash FROM cuenta_cliente WHERE correo=?")){p.setString(1,correo);try(ResultSet r=p.executeQuery()){return r.next() && Seguridad.verificar(clave,r.getString(2))?r.getInt(1):0;}}
 }
 public void registrar(String correo,String clave,String n,String t,String d) throws SQLException,GeneralSecurityException {
  try(Connection c=Conexion.conectar();PreparedStatement p=c.prepareStatement("INSERT INTO cuenta_cliente(correo,clave_hash,nombre,telefono,direccion) VALUES(?,?,?,?,?)")){p.setString(1,correo);p.setString(2,Seguridad.generarHash(clave));p.setString(3,n);p.setString(4,t);p.setString(5,d);p.executeUpdate();}
 }
 public void perfil(int id,String n,String t,String d) throws SQLException {try(Connection c=Conexion.conectar();PreparedStatement p=c.prepareStatement("UPDATE cuenta_cliente SET nombre=?,telefono=?,direccion=? WHERE id_cuenta=?")){p.setString(1,n);p.setString(2,t);p.setString(3,d);p.setInt(4,id);p.executeUpdate();}}
 public List<Map<String,Object>> consultar(String sql,int id) throws SQLException {try(Connection c=Conexion.conectar();PreparedStatement p=c.prepareStatement(sql)){if(id>0)p.setInt(1,id);try(ResultSet r=p.executeQuery()){List<Map<String,Object>> l=new ArrayList<>();while(r.next()){Map<String,Object> m=new HashMap<>();for(int i=1;i<=r.getMetaData().getColumnCount();i++)m.put(r.getMetaData().getColumnLabel(i),r.getObject(i));l.add(m);}return l;}}}
 public void opinar(int cuenta,int pedido,int estrellas,String comentario) throws SQLException {try(Connection c=Conexion.conectar();PreparedStatement p=c.prepareStatement("INSERT INTO opinion(id_pedido,estrellas,comentario) SELECT p.id_pedido,?,? FROM pedido p JOIN cuenta_pedido cp ON cp.id_pedido=p.id_pedido WHERE cp.id_cuenta=? AND p.id_pedido=? AND p.estado='Entregado'")){p.setInt(1,estrellas);p.setString(2,comentario);p.setInt(3,cuenta);p.setInt(4,pedido);if(p.executeUpdate()!=1)throw new IllegalArgumentException();}}
}
