<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Acceso del personal | Luchito El Picante</title>

    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common.css">
</head>

<body>
    <header>
        <h1>Luchito El Picante</h1>
        <p>Más fresco, más picante, más peruano.</p>
    </header>

    <main>
        <section class="panel">
            <h2>Acceso del personal</h2>

            <p class="nota">
                Ingresa con tu cuenta para acceder al panel de pedidos.
            </p>

            <c:if test="${error ne null}">
                <p class="error" role="alert">
                    ${fn:escapeXml(error)}
                </p>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <input type="hidden"
                       name="loginToken"
                       value="${fn:escapeXml(loginToken)}">

                <label for="correo">Correo electrónico</label>

                <input type="email"
                       id="correo"
                       name="correo"
                       value="${fn:escapeXml(correo)}"
                       maxlength="150"
                       autocomplete="username"
                       required>

                <label for="clave">Contraseña</label>

                <input type="password"
                       id="clave"
                       name="clave"
                       maxlength="128"
                       autocomplete="current-password"
                       required>

                <button type="submit">Ingresar</button>
            </form>

            <a class="volver" href="${pageContext.request.contextPath}/">
                Volver al inicio
            </a>
        </section>
    </main>

    <footer>
        <p>Jr. Huancarqui 1575 · Delivery en Cercado</p>
    </footer>
</body>
</html>
