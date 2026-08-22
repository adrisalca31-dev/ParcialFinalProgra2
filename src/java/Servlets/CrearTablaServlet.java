package Servlets;

import Conexion.Conexion;
import Conexion.Conexion;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;

@WebServlet("/CrearTablaServlet")
public class CrearTablaServlet extends HttpServlet {

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nombreTabla =
                request.getParameter("nombreTabla");

        String[] nombresCampos =
                request.getParameterValues("nombreCampo");

        String[] tiposCampos =
                request.getParameterValues("tipoCampo");


        if (nombreTabla == null
                || nombreTabla.trim().isEmpty()
                || nombresCampos == null
                || tiposCampos == null
                || nombresCampos.length == 0) {

            request.setAttribute(
                    "mensaje",
                    "Debe ingresar el nombre de la tabla y al menos un campo."
            );

            request.setAttribute(
                    "tipo",
                    "danger"
            );

            request.getRequestDispatcher(
                    "resultado.jsp"
            ).forward(request, response);

            return;
        }


        try {

            validarNombre(nombreTabla);


            StringBuilder sql =
                    new StringBuilder();

            sql.append("CREATE TABLE `")
               .append(nombreTabla)
               .append("` (");


            for (int i = 0;
                    i < nombresCampos.length;
                    i++) {

                validarNombre(nombresCampos[i]);

                validarTipo(tiposCampos[i]);


                if (i > 0) {

                    sql.append(", ");

                }


                sql.append("`")
                   .append(nombresCampos[i])
                   .append("` ")
                   .append(tiposCampos[i]);

            }


            sql.append(")");


            try (Connection conexion =
                         Conexion.conectar();
                 Statement statement =
                         conexion.createStatement()) {

                statement.executeUpdate(
                        sql.toString()
                );

            }


            request.setAttribute(
                    "mensaje",
                    "La tabla '" + nombreTabla
                    + "' fue creada correctamente."
            );

            request.setAttribute(
                    "tipo",
                    "success"
            );


        } catch (Exception e) {

            request.setAttribute(
                    "mensaje",
                    "No se pudo crear la tabla: "
                    + e.getMessage()
            );

            request.setAttribute(
                    "tipo",
                    "danger"
            );

        }


        request.getRequestDispatcher(
                "resultado.jsp"
        ).forward(request, response);

    }


    private void validarNombre(
            String nombre)
            throws SQLException {

        if (nombre == null
                || nombre.trim().isEmpty()) {

            throw new SQLException(
                    "El nombre no puede estar vacío."
            );
        }


        if (!nombre.matches(
                "[a-zA-Z_][a-zA-Z0-9_]*")) {

            throw new SQLException(
                    "El nombre contiene caracteres no permitidos."
            );
        }

    }


    private void validarTipo(
            String tipo)
            throws SQLException {

        if (!tipo.equals("VARCHAR(50)")
                && !tipo.equals("INT")
                && !tipo.equals("DECIMAL(10,2)")
                && !tipo.equals("DATE")) {

            throw new SQLException(
                    "Tipo de dato no permitido."
            );

        }

    }

}