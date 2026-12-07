package com.luchito.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Conexion {

    private static final String URL =
        "jdbc:mysql://localhost:3306/luchito_el_picante?sslMode=DISABLED&allowPublicKeyRetrieval=true&serverTimezone=UTC";

    private static final String USUARIO = System.getenv().getOrDefault("LUCHITO_DB_USER", "root");
    private static final String CLAVE = System.getenv().getOrDefault("LUCHITO_DB_PASSWORD", "");
    public static Connection conectar() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                    "No se encontró el conector de MySQL en el proyecto.", e);
        }

        return DriverManager.getConnection(URL, USUARIO, CLAVE);
    }
}
