<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">

    <title>Crear Tabla</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
          rel="stylesheet">

</head>

<body class="bg-light">

<div class="container py-5">

    <div class="card shadow mx-auto"
         style="max-width: 900px;">

        <div class="card-body p-4">

            <h1 class="text-center fw-bold mb-4">
                Crear nueva tabla
            </h1>

            <form action="CrearTablaServlet"
                  method="post">

                <div class="mb-4">

                    <label class="form-label fw-bold">
                        Nombre de la tabla
                    </label>

                    <input type="text"
                           name="nombreTabla"
                           class="form-control"
                           required>

                </div>


                <h4 class="mb-3">
                    Campos
                </h4>


                <div id="campos">


                    <div class="row mb-3 campo">

                        <div class="col-md-5">

                            <input type="text"
                                   name="nombreCampo"
                                   class="form-control"
                                   placeholder="Nombre del campo"
                                   required>

                        </div>


                        <div class="col-md-5">

                            <select name="tipoCampo"
                                    class="form-select"
                                    required>

                                <option value="">
                                    Seleccione un tipo
                                </option>

                                <option value="VARCHAR(50)">
                                    VARCHAR(50)
                                </option>

                                <option value="INT">
                                    INT
                                </option>

                                <option value="DECIMAL(10,2)">
                                    DECIMAL(10,2)
                                </option>

                                <option value="DATE">
                                    DATE
                                </option>

                            </select>

                        </div>


                        <div class="col-md-2">

                            <button type="button"
                                    class="btn btn-danger w-100"
                                    onclick="eliminarCampo(this)">

                                X

                            </button>

                        </div>

                    </div>


                </div>


                <button type="button"
                        class="btn btn-secondary mb-4"
                        onclick="agregarCampo()">

                    + Agregar campo

                </button>


                <div class="d-flex gap-2">

                    <a href="index.jsp"
                       class="btn btn-outline-secondary">

                        Volver

                    </a>

                    <button type="submit"
                            class="btn btn-primary">

                        Crear tabla

                    </button>

                </div>

            </form>

        </div>

    </div>

</div>


<script>

function agregarCampo() {

    const contenedor = document.getElementById("campos");

    const campo = document.createElement("div");

    campo.className = "row mb-3 campo";

    campo.innerHTML = `

        <div class="col-md-5">

            <input type="text"
                   name="nombreCampo"
                   class="form-control"
                   placeholder="Nombre del campo"
                   required>

        </div>

        <div class="col-md-5">

            <select name="tipoCampo"
                    class="form-select"
                    required>

                <option value="">
                    Seleccione un tipo
                </option>

                <option value="VARCHAR(50)">
                    VARCHAR(50)
                </option>

                <option value="INT">
                    INT
                </option>

                <option value="DECIMAL(10,2)">
                    DECIMAL(10,2)
                </option>

                <option value="DATE">
                    DATE
                </option>

            </select>

        </div>

        <div class="col-md-2">

            <button type="button"
                    class="btn btn-danger w-100"
                    onclick="eliminarCampo(this)">

                X

            </button>

        </div>

    `;

    contenedor.appendChild(campo);
}


function eliminarCampo(boton) {

    const campos =
        document.querySelectorAll(".campo");

    if (campos.length > 1) {

        boton.closest(".campo").remove();

    }

}

</script>

</body>

</html>