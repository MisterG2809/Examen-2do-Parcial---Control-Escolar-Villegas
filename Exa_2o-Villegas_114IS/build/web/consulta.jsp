<%@page import="java.sql.*"%>
<%@page import="config.Conexion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Consulta de Alumnos | Villegas SA de CV</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <h2 class="text-center mb-4">Control Escolar - Alumnos Registrados</h2>
        
        <div class="table-responsive shadow-sm bg-white p-3 rounded">
            <table class="table table-hover align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>Matrícula</th>
                        <th>Nombre</th>
                        <th>Carrera</th>
                        <th>Cal 1</th>
                        <th>Cal 2</th>
                        <th>Promedio</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            Conexion cn = new Conexion();
                            Connection con = cn.getConnection();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT * FROM alumnos");

                            while(rs.next()) {
                    %>
                        <tr>
                            <td><%= rs.getInt("matricula") %></td>
                            <td><%= rs.getString("nombre") %></td>
                            <td><%= rs.getString("carrera") %></td>
                            <td><%= rs.getDouble("calificacion1") %></td>
                            <td><%= rs.getDouble("calificacion2") %></td>
                            <td class="fw-bold"><%= rs.getDouble("promedio") %></td>
                        </tr>
                    <%
                            }
                            con.close();
                        } catch (Exception e) {
                            out.print("<tr><td colspan='6' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>
            </table>
        </div>
        
        <div class="mt-4 text-center">
            <a href="index.jsp" class="btn btn-outline-dark">Registrar Nuevo Alumno</a>
        </div>
    </div>
</body>
</html>
