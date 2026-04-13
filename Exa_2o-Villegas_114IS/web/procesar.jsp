<%@page import="java.sql.*"%>
<%@page import="config.Conexion"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Recibir parámetros del formulario
    String matStr = request.getParameter("txtMat");
    String nom = request.getParameter("txtNom");
    String car = request.getParameter("txtCar");
    String c1Str = request.getParameter("txtC1");
    String c2Str = request.getParameter("txtC2");

    if (matStr != null && c1Str != null && c2Str != null) {
        int mat = Integer.parseInt(matStr);
        double c1 = Double.parseDouble(c1Str);
        double c2 = Double.parseDouble(c2Str);
        double prom = (c1 + c2) / 2;

        try {
            Conexion cn = new Conexion();
            Connection con = cn.getConnection();
            
            if (con != null) {
                String sql = "INSERT INTO alumnos (matricula, nombre, carrera, calificacion1, calificacion2, promedio) VALUES (?,?,?,?,?,?)";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, mat);
                ps.setString(2, nom);
                ps.setString(3, car);
                ps.setDouble(4, c1);
                ps.setDouble(5, c2);
                ps.setDouble(6, prom);
                
                ps.executeUpdate();
                con.close();
                response.sendRedirect("consulta.jsp");
            } else {
                out.println("<h3>Error: La conexión es nula. Revisa el Driver y XAMPP.</h3>");
            }
        } catch (Exception e) {
            out.println("<h3>Error al guardar: " + e.getMessage() + "</h3>");
        }
    } else {
        out.println("<h3>Error: Faltan datos en el formulario.</h3>");
    }
%>
<br><a href="index.jsp">Regresar</a>