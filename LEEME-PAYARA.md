# Entrega académica — adaptación Payara
1. Abrir esta carpeta (pom.xml) en NetBeans con JDK 21. En Properties > Run elegir Payara 6. Detener Tomcat. Clean and Build, Run.
2. Conservar la base existente v4; no ejecutar nuevamente scripts destructivos. Para una BD nueva ejecutar luchito_el_picante.sql, datos_demo.sql y migracion_v4.sql en ese orden. Configuración JDBC por variables LUCHITO_DB_URL, LUCHITO_DB_USER, LUCHITO_DB_PASSWORD; por defecto root sin clave, localhost:3306/luchito_el_picante.
3. Abrir http://localhost:8080/CevicheriaLuchito/ y probar carta, carrito, pedido, login, administración, cuenta y opiniones. La carta usa Jakarta Faces y CDI; las demás vistas conservan JSP/Servlets. No es una migración integral a JSF.
4. API base http://localhost:8080/CevicheriaLuchito/resources
- GET /productos y GET /productos/1: JSON, 200/404/500.
- POST /pedidos: Content-Type application/json; ejemplo {"nombre":"Prueba","telefono":"999999999","direccion":"Dirección ficticia","metodoPago":"Efectivo","items":[{"idProducto":1,"cantidad":1}]}. Registra un pedido real y reduce stock. 201/400/403/500.
- PUT /pedidos/1/estado: JSON {"estado":"Listo"}. Requiere sesión de administrador (cookie JSESSIONID) y cabecera X-CSRF-Token con el token de la sesión, visible en el formulario del panel. 200/400/403/404/500.
5. Pruebas de compilación Maven y despliegue pendientes en el equipo del alumno. No se incluye target ni credenciales privadas. El README original describe versiones anteriores; estas instrucciones prevalecen.
