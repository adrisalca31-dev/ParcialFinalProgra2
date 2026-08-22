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
import java.sql.ResultSetMetaData;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ValidarSQLServlet")
public class ValidarSQLServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String sql = request.getParameter("sql");

        String mensaje;
        boolean valido = false;

        List<String> columnas = new ArrayList<>();
        List<List<String>> filas = new ArrayList<>();

        if (sql == null || sql.trim().isEmpty()) {

            mensaje = "Debe ingresar una consulta SQL.";

        } else {

            sql = sql.trim();

            try (Connection conexion = Conexion.conectar();
                 Statement sentencia = conexion.createStatement()) {

                if (!sql.toUpperCase().startsWith("SELECT")) {

                    mensaje = "La consulta debe ser una instrucción SELECT.";

                } else {

                    try (ResultSet resultado =
                            sentencia.executeQuery(sql)) {

                        ResultSetMetaData metaData =
                                resultado.getMetaData();

                        int cantidadColumnas =
                                metaData.getColumnCount();

                        for (int i = 1; i <= cantidadColumnas; i++) {

                            columnas.add(
                                    metaData.getColumnName(i)
                            );
                        }

                        while (resultado.next()) {

                            List<String> fila = new ArrayList<>();

                            for (int i = 1;
                                    i <= cantidadColumnas;
                                    i++) {

                                Object valor =
                                        resultado.getObject(i);

                                fila.add(
                                        valor == null
                                                ? "NULL"
                                                : valor.toString()
                                );
                            }

                            filas.add(fila);
                        }

                        valido = true;

                        mensaje =
                                "La consulta SQL es válida y se ejecutó correctamente.";
                    }
                }

            } catch (Exception e) {

                mensaje =
                        "La consulta SQL no es válida: "
                        + e.getMessage();
            }
        }

        request.setAttribute("mensaje", mensaje);
        request.setAttribute("valido", valido);
        request.setAttribute("columnas", columnas);
        request.setAttribute("filas", filas);

        request.getRequestDispatcher("validarSQL.jsp")
                .forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("validarSQL.jsp")
                .forward(request, response);
    }
}