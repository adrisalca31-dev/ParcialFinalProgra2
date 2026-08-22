<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Parcial Final - Programación II</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

    <div class="container py-5">

        <div class="text-center mb-5">

            <h1 class="fw-bold">
                Administración de Base de Datos
            </h1>

            <p class="text-muted">
                Parcial Final - Programación de Computadoras II
            </p>

        </div>


        <div class="row g-4">


            <div class="col-md-4">

                <div class="card shadow-sm h-100">

                    <div class="card-body text-center p-4">

                        <h3 class="fw-bold">
                            Ejercicio 1
                        </h3>

                        <p class="text-muted">
                            Creación de tablas
                        </p>

                        <a href="crearTabla.jsp"
                           class="btn btn-primary">

                            Crear tabla

                        </a>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card shadow-sm h-100">

                    <div class="card-body text-center p-4">

                        <h3 class="fw-bold">
                            Ejercicio 2
                        </h3>

                        <p class="text-muted">
                            Validación de consultas SQL
                        </p>

                        <a href="validarSQL.jsp"
                           class="btn btn-success">

                            Validar SQL

                        </a>

                    </div>

                </div>

            </div>


            <div class="col-md-4">

                <div class="card shadow-sm h-100">

                    <div class="card-body text-center p-4">

                        <h3 class="fw-bold">
                            Ejercicio 3
                        </h3>

                        <p class="text-muted">
                            Administración de tablas
                        </p>

                        <a href="AdministrarTablasServlet"
                           class="btn btn-danger">

                            Administrar tablas

                        </a>

                    </div>

                </div>

            </div>


        </div>

    </div>

</body>

</html>