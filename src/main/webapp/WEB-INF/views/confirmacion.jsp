<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pedido registrado | Luchito El Picante</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/confirmacion.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
</head>
<body>

    <header>
        <h1>Luchito El Picante</h1>
        <p>Más fresco, más picante, más peruano.</p>
    </header>

    <main>
        <section class="confirmacion">
            <div class="simbolo" aria-hidden="true">✓</div>

            <h2>¡Tu pedido fue registrado!</h2>

            <p class="numero">Pedido N.º ${idPedido}</p>

            <p>Estado al registrar:</p>
            <span class="estado">Recibido</span>

            <p class="nota">
                Tu pedido se guardó correctamente.
                El pago y la entrega se coordinarán contigo.
                Esta confirmación no acredita un pago.
            </p>

            <div class="acciones">
                <a class="boton" href="${pageContext.request.contextPath}/menu">
                    Volver al menú
                </a>

                <a class="boton secundario" href="${pageContext.request.contextPath}/">
                    Ir al inicio
                </a>
            </div>
        </section>
    </main>

    <footer>
        <p>Jr. Huancarqui 1575 · Delivery en Cercado</p>
        <p>Yape · Plin · Efectivo</p>
    </footer>

</body>
</html>