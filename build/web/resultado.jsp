<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Resultado</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

<div class="container py-5">

    <div class="card shadow mx-auto"
         style="max-width: 700px;">

        <div class="card-body text-center p-5">

            <%
                String mensaje =
                        (String) request.getAttribute("mensaje");

                String tipo =
                        (String) request.getAttribute("tipo");

                if (mensaje == null) {

                    mensaje =
                            "No hay información para mostrar.";

                    tipo = "secondary";

                }
            %>


            <div class="alert alert-<%= tipo %>">

                <%= mensaje %>

            </div>


            <a href="index.jsp"
               class="btn btn-primary">

                Volver al inicio

            </a>

        </div>

    </div>

</div>

</body>

</html>