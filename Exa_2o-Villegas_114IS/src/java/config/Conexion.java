package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {
    
    // Objeto de conexión
    private Connection con;

    // Datos de la base de datos (Verifica que coincidan con XAMPP)
    private final String bd = "universidad_db";
    private final String user = "root";
    private final String pass = ""; // Vacío por defecto en XAMPP
    private final String host = "localhost";
    private final String port = "3306"; // El puerto que aparece en el panel de XAMPP para MySQL
    
    // URL con parámetros de seguridad y zona horaria para evitar errores de conexión
    private final String url = "jdbc:mysql://" + host + ":" + port + "/" + bd + 
                               "?useSSL=false" +
                               "&allowPublicKeyRetrieval=true" +
                               "&serverTimezone=UTC" +
                               "&useUnicode=true" +
                               "&characterEncoding=UTF-8";

    public Connection getConnection() {
        try {
            // Paso 1: Intentar registrar el driver moderno de MySQL 8
            // Esta forma es más robusta para GlassFish 6
            // Quitamos el ".cj" porque tu JAR es versión 5.1
DriverManager.registerDriver(new com.mysql.jdbc.Driver());
            
            // Paso 2: Establecer la conexión
            con = DriverManager.getConnection(url, user, pass);
            
            // Mensaje de éxito en la consola de NetBeans (Output)
            System.out.println("EXITO: Conectado a la base de datos " + bd);
            
        } catch (SQLException e) {
            // Si hay un error de SQL (Contraseña, nombre de BD, puerto)
            System.err.println("ERROR SQL: " + e.getMessage());
            con = null;
        } catch (Exception e) {
            // Cualquier otro error (Driver no encontrado)
            System.err.println("ERROR GENERAL: " + e.getMessage());
            con = null;
        }
        return con;
    }
    
    // Método opcional para cerrar la conexión
    public void cerrarConexion() {
        try {
            if (con != null && !con.isClosed()) {
                con.close();
            }
        } catch (SQLException e) {
            System.err.println("Error al cerrar: " + e.getMessage());
        }
    }
}