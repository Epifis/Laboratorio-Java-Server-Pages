<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Página de Respuesta</title>
    </head>
    <body>
        <jsp:useBean id="mybean" scope="session" class="org.mypackage.hello.NameHandler" />
        <jsp:setProperty name="mybean" property="*" />
        
        <c:set var="saludo" value="${mybean.greeting}" />
        
        <h1>
            <c:choose>
                <c:when test="${saludo == 'Buenos días'}">
                    🌅 ${saludo},
                </c:when>
                <c:when test="${saludo == 'Buenas tardes'}">
                    ☀️ ${saludo},
                </c:when>
                <c:otherwise>
                    🌙 ${saludo},
                </c:otherwise>
            </c:choose>
            <jsp:getProperty name="mybean" property="name" />!
        </h1>
        
        <p>
            Tu fecha de nacimiento es: <strong><jsp:getProperty name="mybean" property="birthdate" /></strong><br>
            Por lo tanto, tu edad es: <strong>${mybean.age} años</strong>.
        </p>
        
        <br>
        <a href="index.jsp">Volver al formulario</a>
    </body>
</html>