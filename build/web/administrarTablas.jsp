<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Administrar Tablas</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

    <div class="container mt-5">

        <div class="card shadow mx-auto"
             style="max-width: 900px;">

            <div class="card-body p-4">

                <h1 class="text-center mb-4">
                    Administración de tablas
                </h1>

                <p class="text-center text-muted mb-4">
                    Tablas disponibles en la base de datos
                    <strong>parcial_final</strong>.
                </p>


                <%-- MENSAJE DE ÉXITO --%>

                <%
                    String mensaje =
                            (String) request.getAttribute("mensaje");

                    if (mensaje != null) {
                %>

                    <div class="alert alert-success">
                        <strong>Éxito:</strong>
                        <%= mensaje %>
                    </div>

                <%
                    }
                %>


                <%-- MENSAJE DE ERROR --%>

                <%
                    String error =
                            (String) request.getAttribute("error");

                    if (error != null) {
                %>

                    <div class="alert alert-danger">
                        <strong>Error:</strong>
                        <%= error %>
                    </div>

                <%
                    }
                %>


                <%
                    List<String> tablas =
                            (List<String>) request.getAttribute("tablas");

                    if (tablas != null && !tablas.isEmpty()) {
                %>


                    <div class="table-responsive">

                        <table class="table table-bordered table-hover align-middle">

                            <thead class="table-dark">

                                <tr>

                                    <th style="width: 80px;">
                                        #
                                    </th>

                                    <th>
                                        Nombre de la tabla
                                    </th>

                                    <th style="width: 180px;">
                                        Acción
                                    </th>

                                </tr>

                            </thead>

                            <tbody>

                                <%
                                    int contador = 1;

                                    for (String tabla : tablas) {
                                %>

                                    <tr>

                                        <td>
                                            <%= contador++ %>
                                        </td>

                                        <td>
                                            <strong>
                                                <%= tabla %>
                                            </strong>
                                        </td>

                                        <td>

                                            <form method="get"
                                                  action="AdministrarTablasServlet"
                                                  onsubmit="return confirmarEliminacion('<%= tabla %>');">

                                                <input type="hidden"
                                                       name="accion"
                                                       value="eliminar">

                                                <input type="hidden"
                                                       name="tabla"
                                                       value="<%= tabla %>">

                                                <button type="submit"
                                                        class="btn btn-danger btn-sm">

                                                    Eliminar

                                                </button>

                                            </form>

                                        </td>

                                    </tr>

                                <%
                                    }
                                %>

                            </tbody>

                        </table>

                    </div>


                <%
                    } else if (error == null) {
                %>

                    <div class="alert alert-warning text-center">

                        No hay tablas disponibles en la base de datos.

                    </div>

                <%
                    }
                %>


                <div class="text-center mt-4">

                    <a href="index.jsp"
                       class="btn btn-primary">

                        Volver al inicio

                    </a>

                </div>

            </div>

        </div>

    </div>


    <script>

        function confirmarEliminacion(tabla) {

            return confirm(
                "¿Está seguro de que desea eliminar la tabla '" +
                tabla +
                "'?\n\nEsta acción no se puede deshacer."
            );

        }

    </script>

</body>

</html>