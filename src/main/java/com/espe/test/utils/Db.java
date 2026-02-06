package com.espe.test.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public final class Db {
    private static final String URL="jdbc:mysql://localhost:3308/sisdb2026?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER="root";
    private static final String PASS="WdCeron#0510";

    private Db(){
    }

    public static Connection getConnection() throws SQLException{
        return DriverManager.getConnection(URL,USER,PASS);
    }

    public static void closeConnection(Connection connection) {
        try {
            if (connection != null && !connection.isClosed()) {
                connection.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}