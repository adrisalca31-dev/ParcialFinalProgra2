package Servlets;

import Conexion.Conexion;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/AdministrarTablasServlet")
public class AdministrarTablasServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");

        // ==============================
        // ELIMINAR TABLA
        // ==============================

        if ("eliminar".equals(accion)) {

            String tabla = request.getParameter("tabla");

            if (tabla != null && tabla.matches("[a-zA-Z0-9_]+")) {

                String sql = "DROP TABLE `" + tabla + "`";

                try (Connection conexion = Conexion.conectar();
                     Statement sentencia = conexion.createStatement()) {

                    sentencia.executeUpdate(sql);

                    request.setAttribute(
                            "mensaje",
                            "La tabla '" + tabla + "' fue eliminada correctamente."
                    );

                } catch (Exception e) {

                    request.setAttribute(
                            "error",
                            "No se pudo eliminar la tabla: "
                            + e.getMessage()
                    );
                }

            } else {

                request.setAttribute(
                        "error",
                        "Nombre de tabla no válido."
                );
            }
        }

        // ==============================
        // LISTAR TABLAS
        // ==============================

        List<String> tablas = new ArrayList<>();

        try (Connection conexion = Conexion.conectar();
             Statement sentencia = conexion.createStatement();
             ResultSet resultado = sentencia.executeQuery("SHOW TABLES")) {

            while (resultado.next()) {
                tablas.add(resultado.getString(1));
            }

            request.setAttribute("tablas", tablas);

        } catch (Exception e) {

            request.setAttribute(
                    "error",
                    "No se pudieron obtener las tablas: "
                    + e.getMessage()
            );
        }

        request.getRequestDispatcher("administrarTablas.jsp")
                .forward(request, response);
    }
}