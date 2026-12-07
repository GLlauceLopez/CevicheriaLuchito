<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Panel de pedidos | Luchito El Picante</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/pedidos.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
</head>

<body>
    <header>
        <h1>Luchito El Picante</h1>
        <p>Panel del personal</p>
        <a href="${pageContext.request.contextPath}/">Ir al inicio</a>
    </header>

    <main>
<section class="personal"><label>Filtrar estado <select id="filtroEstado"><option value="">Todos</option><option>Recibido</option><option>En preparación</option><option>Listo</option><option>Entregado</option></select></label> <label>Fecha (dd/mm/aaaa) <input id="filtroFecha" placeholder="24/11/2026"></label></section>
        <section class="personal">
            <h2>Panel de pedidos</h2>

            <c:if test="${usuario ne null}">
                <p>
                    <strong>Usuario:</strong>
                    ${fn:escapeXml(usuario.nombre)}
                </p>

                <p>
                    <strong>Rol:</strong>
                    ${fn:escapeXml(usuario.rol)}
                </p>
            </c:if>

            <c:if test="${usuario.rol eq 'Administrador'}"><a class="boton" href="${pageContext.request.contextPath}/admin">Administración</a></c:if>
            <a class="boton" href="${pageContext.request.contextPath}/pedidos">
                Actualizar lista
            </a><form class="logout" action="${pageContext.request.contextPath}/logout" method="post"><input type="hidden" name="csrfToken" value="${fn:escapeXml(sessionScope.csrfToken)}"><button class="boton">Cerrar sesión</button></form>
        </section>

        <c:choose><c:when test="${empty pedidos}">

            <section class="vacio">
                <p>Todavía no hay pedidos registrados.</p>
            </section>

        </c:when><c:otherwise>

            <c:forEach var="pedido" items="${pedidos}">

                <article class="pedido" data-estado="${fn:escapeXml(pedido.estado)}" data-fecha="${pedido.fechaFormateada}">
                    <div class="cabecera-pedido">
                        <h3>Pedido N.º ${pedido.idPedido}</h3>

                        <span class="estado">
                            ${fn:escapeXml(pedido.estado)}
                        </span>
                    </div>

                    <div class="datos">
                        <p>
                            <strong>Cliente:</strong>
                            ${fn:escapeXml(pedido.nombreCliente)}
                        </p>

                        <p>
                            <strong>Teléfono:</strong>
                            ${fn:escapeXml(pedido.telefonoCliente)}
                        </p>

                        <p>
                            <strong>Fecha:</strong>
                            ${pedido.fechaFormateada}
                        </p>

                        <p>
                            <strong>Método de pago:</strong>
                            ${fn:escapeXml(pedido.metodoPago)}
                        </p>

                        <p>
                            <strong>Dirección de entrega:</strong>
                            ${fn:escapeXml(pedido.direccionEntrega)}
                        </p>

                        <p class="total">
                            Total: S/
                            ${pedido.total}
                        </p>
                    </div>
                <c:if test="${usuario.rol eq 'Administrador'}"><form class="estado-form" action="${pageContext.request.contextPath}/pedidos" method="post"><input type="hidden" name="csrfToken" value="${fn:escapeXml(sessionScope.csrfToken)}"><input type="hidden" name="idPedido" value="${pedido.idPedido}"><label for="estado-${pedido.idPedido}">Nuevo estado</label><select id="estado-${pedido.idPedido}" name="estado"><option <c:if test="${pedido.estado eq 'Recibido'}">selected</c:if>>Recibido</option><option <c:if test="${pedido.estado eq 'En preparación'}">selected</c:if>>En preparación</option><option <c:if test="${pedido.estado eq 'Listo'}">selected</c:if>>Listo</option><option <c:if test="${pedido.estado eq 'Entregado'}">selected</c:if>>Entregado</option></select><button class="boton">Guardar estado</button></form></c:if></article>

            </c:forEach>

        </c:otherwise></c:choose>
    </main>

    <footer>
        <p>Jr. Huancarqui 1575 · Luchito El Picante</p>
    </footer>
<script src="${pageContext.request.contextPath}/js/filtro-pedidos.js" defer></script></body>
</html>
