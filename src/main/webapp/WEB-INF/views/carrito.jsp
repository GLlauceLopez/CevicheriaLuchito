<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Carrito | Luchito El Picante</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/carrito.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
</head>

<body>
    <header>
        <h1>Luchito El Picante</h1>
        <p>Más fresco, más picante, más peruano.</p>
        <a href="${pageContext.request.contextPath}/menu">Volver al menú</a>
    </header>

    <main>
        <h2>Tu carrito</h2>

        <c:if test="${error ne null}">
            <p class="error" role="alert">${fn:escapeXml(error)}</p>
        </c:if>

        <c:choose><c:when test="${empty items}">

            <section class="vacio">
                <p>Tu carrito está vacío.</p>

                <a class="boton" href="${pageContext.request.contextPath}/menu">
                    Ver menú
                </a>
            </section>

        </c:when><c:otherwise>

            <c:forEach var="item" items="${items}">

                <article class="producto">
                    <h3>${fn:escapeXml(item.producto.nombre)}</h3>

                    <p>
                        Precio por unidad:
                        S/ ${item.producto.precio}
                    </p>

                    <p>
                        Subtotal:
                        <strong>S/ ${item.subtotal}</strong>
                    </p>

                    <form action="${pageContext.request.contextPath}/carrito" method="post">
                        <input type="hidden" name="csrfToken"
                               value="${fn:escapeXml(sessionScope.csrfToken)}">

                        <input type="hidden" name="accion" value="actualizar">

                        <input type="hidden" name="idProducto"
                               value="${item.producto.idProducto}">

                        <label for="cantidad-${item.producto.idProducto}">Cantidad:</label>

                        <div class="controles">
                            <button type="button" class="cambio"
                                    data-cambio="-1"
                                    aria-label="Disminuir cantidad">
                                −
                            </button>

                            <input type="number"
                                   class="cantidad"
                                   id="cantidad-${item.producto.idProducto}"
                                   name="cantidad"
                                   value="${item.cantidad}"
                                   min="0"
                                   step="1"
                                   required>

                            <button type="button" class="cambio"
                                    data-cambio="1"
                                    aria-label="Aumentar cantidad">
                                +
                            </button>

                            <button type="submit">Actualizar</button>
                        </div>

                        <p class="nota">
                            Pulsa Actualizar para guardar el cambio.
                            Si colocas 0, se quitará el producto.
                        </p>
                    </form>

                    <form action="${pageContext.request.contextPath}/carrito"
                          method="post" class="form-quitar">

                        <input type="hidden" name="csrfToken"
                               value="${fn:escapeXml(sessionScope.csrfToken)}">

                        <input type="hidden" name="accion" value="eliminar">

                        <input type="hidden" name="idProducto"
                               value="${item.producto.idProducto}">

                        <button type="submit" class="quitar">
                            Quitar producto
                        </button>
                    </form>
                </article>

            </c:forEach>

            <section class="resumen">
                <h2>Resumen</h2>

                <p class="total">
                    Total estimado: S/ ${total}
                </p>

                <p class="nota">
                    El stock y los precios vigentes se verificarán
                    al confirmar el pedido.
                    Si cambias cantidades, pulsa Actualizar antes de continuar.
                </p>

                <div class="acciones">
                    <a class="boton continuar"
                       href="${pageContext.request.contextPath}/pedido">
                        Continuar con el pedido
                    </a>

                    <a class="boton secundario"
                       href="${pageContext.request.contextPath}/menu">
                        Seguir comprando
                    </a>

                    <form action="${pageContext.request.contextPath}/carrito" method="post">
                        <input type="hidden" name="csrfToken"
                               value="${fn:escapeXml(sessionScope.csrfToken)}">

                        <input type="hidden" name="accion" value="vaciar">

                        <button type="submit" class="quitar">
                            Vaciar carrito
                        </button>
                    </form>
                </div>
            </section>

        </c:otherwise></c:choose>
    </main>

    <footer>
        <p>Jr. Huancarqui 1575 · Delivery en Cercado</p>
        <p>Yape · Plin · Efectivo</p>
    </footer>

    <script src="${pageContext.request.contextPath}/js/carrito.js" defer></script>
</body>
</html>