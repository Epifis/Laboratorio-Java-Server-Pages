<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Formulario de Entrada</title>
    </head>
    <body>
        <h1>Formulario de Entrada</h1>
        <form name="Name Input Form" action="response.jsp" method="POST">
            <label for="name">Tu Nombre:</label>
            <input type="text" name="name" id="name" required />
            <br><br>
            <label for="birthdate">Tu Fecha de Nacimiento:</label>
            <input type="date" name="birthdate" id="birthdate" required />
            <br><br>
            <input type="submit" value="Enviar" />
        </form>
    </body>
</html>