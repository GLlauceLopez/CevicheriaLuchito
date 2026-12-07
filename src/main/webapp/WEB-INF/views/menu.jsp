<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Menú | Luchito El Picante</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/menu.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
    <script src="${pageContext.request.contextPath}/js/menu.js" defer></script>
</head>

<body>
    <header>
        <h1>Luchito El Picante</h1>
        <p>Más fresco, más picante, más peruano.</p>

        <nav>
            <a href="${pageContext.request.contextPath}/">Volver al inicio</a>
            <a href="${pageContext.request.contextPath}/carrito">Ver carrito</a>
        </nav>
    </header>

    <main>
        <h2>Nuestro menú</h2>
        <p>
            Elige la cantidad de cada bandeja.
            Deja en 0 las que no quieras agregar.
        </p>

        <c:choose><c:when test="${empty productos}">

            <p>No hay productos disponibles por el momento.</p>

        </c:when><c:otherwise>

            <form action="${pageContext.request.contextPath}/carrito" method="post">

                <input type="hidden" name="csrfToken"
                       value="${fn:escapeXml(sessionScope.csrfToken)}">

                <input type="hidden" name="accion"
                       value="agregarSeleccion">

                <div class="productos">

                    <c:forEach var="producto" items="${productos}">

                        <article class="producto" data-precio="${producto.precio}">
                            <c:choose>
                                <c:when test="${fn:contains(fn:toLowerCase(producto.nombre), 'pequeña')}"><img class="foto-producto" src="${pageContext.request.contextPath}/img/ceviche-pequeno.webp" alt="Bandeja pequeña de ceviche"></c:when>
                                <c:when test="${fn:contains(fn:toLowerCase(producto.nombre), 'grande')}"><img class="foto-producto" src="${pageContext.request.contextPath}/img/ceviche-grande.webp" alt="Bandeja grande de ceviche"></c:when>
                            </c:choose>
                            <h3>
                                ${fn:escapeXml(producto.nombre)}
                            </h3>

                            <p>
                                ${fn:escapeXml(producto.descripcion)}
                            </p>

                            <p class="precio">
                                S/ ${producto.precio}
                            </p>

                            <p>
                                Disponibles: ${producto.stock}
                            </p>

                            <input type="hidden" name="idProducto"
                                   value="${producto.idProducto}">

                            <label for="cantidad-${producto.idProducto}">
                                Cantidad:
                            </label>

                            <div class="selector-cantidad"><button type="button" data-paso="-1" aria-label="Reducir cantidad">−</button>
                            <input type="number"
                                   id="cantidad-${producto.idProducto}"
                                   name="cantidad_${producto.idProducto}"
                                   value="0"
                                   min="0"
                                   max="${producto.stock}"
                                   step="1"
                                   required>
                            <button type="button" data-paso="1" aria-label="Aumentar cantidad">+</button></div>
                        </article>

                    </c:forEach>

                </div>

                <p class="nota-fotos">Imágenes referenciales basadas en las bandejas originales.</p>
                <div class="acciones">
                    <p>Selección: <output id="total-seleccion" aria-live="polite">S/ 0.00</output></p>
                    <button class="boton" type="submit">
                        Agregar selección al carrito
                    </button>
                </div>

            </form>

        </c:otherwise></c:choose>
    </main>

    <footer>
        <p>Jr. Huancarqui 1575 · Delivery en Cercado</p>
        <p>Yape · Plin · Efectivo</p>
    </footer>
</body>
</html>