<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Confirmar pedido | Luchito El Picante</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/pedido.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
</head>

<body>
    <header>
        <h1>Luchito El Picante</h1>
        <p>Completa tu pedido</p>
        <a href="${pageContext.request.contextPath}/carrito">Volver al carrito</a>
    </header>

    <main>
        <c:if test="${errorPedido ne null}">
            <p class="error" role="alert">
                ${fn:escapeXml(errorPedido)}
            </p>
        </c:if>

        <section class="panel">
            <h2>Resumen del pedido</h2>

            <c:forEach items="${items}" var="item">
                <div class="producto">
                    <p>
                        <strong>
                            ${fn:escapeXml(item.producto.nombre)}
                        </strong>
                    </p>

                    <p>
                        Cantidad: ${item.cantidad}
                        · Subtotal:
                        S/ ${item.subtotal}
                    </p>
                </div>
            </c:forEach>

            <p class="total">
                Total estimado:
                S/ ${empty total ? '0.00' : total}
            </p>

            <p>
                Al confirmar se verifican el stock y los precios vigentes.
            </p>
        </section>

        <section class="panel">
            <h2>Datos para la entrega</h2><p><a href="${pageContext.request.contextPath}/cuenta">Mi cuenta</a> · Inicia sesión antes de confirmar para guardar el pedido en tu historial.</p>
            <p>Delivery en Cercado de Lima.</p>

            <form action="${pageContext.request.contextPath}/pedido" method="post">
                <input type="hidden" name="csrfToken"
                       value="${fn:escapeXml(sessionScope.csrfToken)}">

                <input type="hidden" name="pedidoToken"
                       value="${fn:escapeXml(sessionScope.pedidoToken)}">

                <label for="nombre">Nombre completo</label>
                <input type="text"
                       id="nombre"
                       name="nombre"
                       maxlength="100"
                       autocomplete="name"
                       required>

                <label for="telefono">Teléfono</label>
                <input type="tel"
                       id="telefono"
                       name="telefono"
                       pattern="[0-9]{9}"
                       minlength="9"
                       maxlength="9"
                       inputmode="numeric"
                       autocomplete="tel-national"
                       title="Ingresa 9 dígitos, sin espacios."
                       placeholder="Ejemplo: 987654321"
                       required>

                <label for="direccion">Dirección de entrega</label>
                <textarea id="direccion"
                          name="direccion"
                          maxlength="255"
                          autocomplete="street-address"
                          placeholder="Calle, número y referencia"
                          required></textarea>

                <label for="metodoPago">Método de pago</label>
                <select id="metodoPago" name="metodoPago" required>
                    <option value="">Selecciona una opción</option>
                    <option value="Yape">Yape</option>
                    <option value="Plin">Plin</option>
                    <option value="Efectivo">Efectivo</option>
                </select>

                <p>
                    Seleccionar el método de pago no realiza un cobro.
                    El pago se coordina con la cevichería.
                </p>

                <button class="boton" type="submit">
                    Confirmar pedido
                </button>
            </form>
        </section>
    </main>

    <footer>
        <p>Jr. Huancarqui 1575 · Luchito El Picante</p>
        <p>Más fresco, más picante, más peruano.</p>
    </footer>
</body>
</html>