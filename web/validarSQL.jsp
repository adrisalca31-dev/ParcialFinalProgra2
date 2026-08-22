<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Validar SQL</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

    <div class="container mt-5 mb-5">

        <div class="card shadow mx-auto"
             style="max-width: 1000px;">

            <div class="card-body p-4">

                <h1 class="text-center mb-3">
                    Validación de consultas SQL
                </h1>

                <p class="text-center text-muted mb-4">
                    Ingrese una consulta SELECT para validarla y visualizar sus resultados.
                </p>

                <form action="ValidarSQLServlet" method="post">

                    <div class="mb-3">

                        <label for="sql" class="form-label fw-bold">
                            Consulta SQL
                        </label>

                        <textarea
                            class="form-control"
                            id="sql"
                            name="sql"
                            rows="6"
                            placeholder="Ejemplo: SELECT * FROM productos;"
                            required><%= request.getParameter("sql") != null
                                    ? request.getParameter("sql")
                                    : "" %></textarea>

                    </div>

                    <div class="d-grid">

                        <button type="submit"
                                class="btn btn-primary">

                            Validar consulta

                        </button>

                    </div>

                </form>

                <%
                    String mensaje =
                            (String) request.getAttribute("mensaje");

                    Boolean valido =
                            (Boolean) request.getAttribute("valido");

                    List<String> columnas =
                            (List<String>) request.getAttribute("columnas");

                    List<List<String>> filas =
                            (List<List<String>>) request.getAttribute("filas");

                    if (mensaje != null) {
                %>

                    <div class="alert <%= Boolean.TRUE.equals(valido)
                            ? "alert-success"
                            : "alert-danger" %> mt-4">

                        <strong>
                            <%= Boolean.TRUE.equals(valido)
                                    ? "Consulta válida"
                                    : "Error en la consulta" %>
                        </strong>

                        <br>

                        <%= mensaje %>

                    </div>

                <%
                    }

                    if (Boolean.TRUE.equals(valido)
                            && columnas != null
                            && !columnas.isEmpty()) {
                %>

                    <h4 class="mt-4 mb-3">
                        Resultado de la consulta
                    </h4>

                    <div class="table-responsive">

                        <table class="table table-bordered table-hover">

                            <thead class="table-dark">

                                <tr>

                                    <%
                                        for (String columna : columnas) {
                                    %>

                                        <th>
                                            <%= columna %>
                                        </th>

                                    <%
                                        }
                                    %>

                                </tr>

                            </thead>

                            <tbody>

                                <%
                                    if (filas != null && !filas.isEmpty()) {

                                        for (List<String> fila : filas) {
                                %>

                                    <tr>

                                        <%
                                            for (String valor : fila) {
                                        %>

                                            <td>
                                                <%= valor %>
                                            </td>

                                        <%
                                            }
                                        %>

                                    </tr>

                                <%
                                        }

                                    } else {
                                %>

                                    <tr>

                                        <td colspan="<%= columnas.size() %>"
                                            class="text-center text-muted">

                                            La consulta fue válida, pero no devolvió registros.

                                        </td>

                                    </tr>

                                <%
                                    }
                                %>

                            </tbody>

                        </table>

                    </div>

                <%
                    }
                %>

                <div class="text-center mt-4">

                    <a href="index.jsp"
                       class="btn btn-secondary">

                        Volver al inicio

                    </a>

                </div>

            </div>

        </div>

    </div>

</body>

</html>