# Luchito El Picante — versión refactorizada

## Instalación local
1. Descomprime el ZIP en una carpeta nueva. Conserva tu proyecto anterior.
2. Usa JDK 21, Maven (incluido en NetBeans), Tomcat 10.1 y MySQL 8. No uses Tomcat 9 (javax en lugar de jakarta).
3. En MySQL Workbench ejecuta luchito_el_picante.sql SOLO si aún no tienes las tablas. Si ya tienes la BD, conserva los datos y haz una copia de seguridad. Ejecuta datos_demo.sql si necesitas productos y un usuario de prueba.
4. En NetBeans: File > Open Project, selecciona la carpeta que contiene pom.xml. Configura Tomcat 10.1 en Services > Servers. Selecciona el servidor en propiedades del proyecto si se solicita. Clean and Build, luego Run (F6).
5. Conexión local predeterminada: localhost:3306/luchito_el_picante, root, clave vacía (como el original). Si usas otra configuración, define LUCHITO_DB_URL, LUCHITO_DB_USER y LUCHITO_DB_PASSWORD en el entorno del proceso Tomcat y reinícialo. No publiques claves.
6. Acceso del personal desde el pie de la página. Usuario de prueba: admin@luchito.local / LuchitoDemo2026! (solo entorno local; eliminar o cambiar antes de publicar). Stock inicial demo: 20 por producto. Precios demo S/30 y S/50, verificar precios y horarios reales.

## Arquitectura
JSP con EL/JSTL, CSS y JS externos, Servlet controlador, modelos Java, DAO JDBC y MySQL. web.xml prohíbe scriptlets. Se mantienen los flujos originales de compra, CSRF, autenticación PBKDF2 y registro transaccional. Se agrega cierre de sesión y cambio de estado para administrador. El inicio tiene navegación móvil y WhatsApp. No hay pasarela de pago: el método se registra, no se verifica un pago.

## Prueba manual
Abrir inicio > carta > seleccionar cantidades > carrito > modificar/eliminar > confirmar con datos ficticios > comprobar número de pedido y stock en MySQL > iniciar sesión como administrador > cambiar estado > cerrar sesión > verificar que /pedidos exige autenticación. Probar en móvil. Probar error de stock y campos inválidos.

## Pendientes y límites
No se incluyeron fotos reales porque no estaban en el ZIP; la portada es gráfica CSS. Se retiró la opinión de ejemplo y se dejó contacto para comentarios. Sorteo sujeto a confirmación. No hay registro público, Google OAuth, reseñas persistentes, edición de productos desde panel ni cobro online. El administrador puede cambiar estado; el personal puede consultar pedidos. No se ejecutó Maven/Tomcat/MySQL en el entorno de edición; requiere prueba local antes de entregar o publicar.

## Versión visual 2
Incluye imágenes referenciales WebP, galería ampliable y selector de cantidades con subtotal estimado. No requiere cambios SQL. El servidor conserva el cálculo definitivo.

## Versión 3
Abrir /login con la cuenta existente, luego pulsar Administración en el panel de pedidos. No requiere migración SQL. El panel muestra importes de pedidos (no pagos confirmados), clientes y productos. El stock se edita como cantidad absoluta: actualizar la página antes de editar y evitar cambios simultáneos con pedidos. Los filtros de pedidos actúan sobre la lista cargada. Las imágenes existentes corresponden a las dos bandejas originales; no se incluye carga de imágenes para productos nuevos. No se ha probado el despliegue de esta versión en Tomcat/MySQL.

## Versión 4
Ejecutar únicamente migracion_v4.sql en la base existente antes de iniciar. No ejecutar nuevamente el esquema original ni datos_demo.sql. Las cuentas de clientes son independientes del personal. Los pedidos nuevos realizados con sesión de cliente se vinculan dentro de la transacción; los pedidos anteriores o de invitados no se vinculan automáticamente. Opiniones públicas únicamente de pedidos entregados vinculados. Estados conservados: Recibido, En preparación, Listo, Entregado. Pruebas pendientes en Tomcat/MySQL. Para producción faltan HTTPS, limitación de intentos de acceso y moderación de opiniones.
