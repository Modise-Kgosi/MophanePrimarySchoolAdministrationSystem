package com.example.mophaneprimaryschooladministrationsystem.util;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.naming.NamingException;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Database utility class for managing database connections using JNDI connection pooling
 */
public class DatabaseUtil {
    private static final Logger LOGGER = Logger.getLogger(DatabaseUtil.class.getName());
    private static final String JNDI_NAME = "java:comp/env/jdbc/MophaneSchoolDB";

    private static DataSource dataSource = null;

    static {
        initializeDataSource();
    }

    /**
     * Initialize the DataSource from JNDI
     */
    private static void initializeDataSource() {
        try {
            Context initContext = new InitialContext();
            dataSource = (DataSource) initContext.lookup(JNDI_NAME);
            LOGGER.info("DataSource initialized successfully from JNDI: " + JNDI_NAME);
        } catch (NamingException e) {
            LOGGER.log(Level.SEVERE, "Failed to initialize DataSource from JNDI: " + JNDI_NAME, e);
            // Fallback to direct database connection for development
            initializeFallbackDataSource();
        }
    }

    /**
     * Fallback initialization for development/testing environments
     */
    private static void initializeFallbackDataSource() {
        try {
            // For development, you can use a direct connection
            org.apache.commons.dbcp2.BasicDataSource basicDataSource = new org.apache.commons.dbcp2.BasicDataSource();
            basicDataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
            basicDataSource.setUrl("jdbc:mysql://localhost:3306/mophane_school_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true");
            basicDataSource.setUsername("root");
            basicDataSource.setPassword("306914022"); // MySQL password
            basicDataSource.setInitialSize(5);
            basicDataSource.setMaxTotal(20);
            basicDataSource.setMaxIdle(10);
            basicDataSource.setMinIdle(5);
            basicDataSource.setMaxWaitMillis(30000);

            dataSource = basicDataSource;
            LOGGER.info("Fallback DataSource initialized for development");
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Failed to initialize fallback DataSource", e);
            throw new RuntimeException("Unable to initialize database connection", e);
        }
    }

    /**
     * Get a database connection from the connection pool
     *
     * @return Database connection
     * @throws SQLException if unable to get connection
     */
    public static Connection getConnection() throws SQLException {
        if (dataSource == null) {
            throw new SQLException("DataSource not initialized");
        }

        Connection connection = dataSource.getConnection();
        if (connection == null) {
            throw new SQLException("Failed to obtain database connection");
        }

        return connection;
    }

    /**
     * Close database resources safely
     *
     * @param connection Database connection to close
     */
    public static void closeConnection(Connection connection) {
        if (connection != null) {
            try {
                connection.close();
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Failed to close database connection", e);
            }
        }
    }

    /**
     * Close database resources safely
     *
     * @param connection Database connection to close
     * @param statement Statement to close
     */
    public static void closeResources(Connection connection, java.sql.Statement statement) {
        if (statement != null) {
            try {
                statement.close();
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Failed to close statement", e);
            }
        }
        closeConnection(connection);
    }

    /**
     * Close database resources safely
     *
     * @param connection Database connection to close
     * @param statement Statement to close
     * @param resultSet ResultSet to close
     */
    public static void closeResources(Connection connection, java.sql.Statement statement, java.sql.ResultSet resultSet) {
        if (resultSet != null) {
            try {
                resultSet.close();
            } catch (SQLException e) {
                LOGGER.log(Level.WARNING, "Failed to close result set", e);
            }
        }
        closeResources(connection, statement);
    }

    /**
     * Test the database connection
     *
     * @return true if connection is successful, false otherwise
     */
    public static boolean testConnection() {
        try (Connection connection = getConnection()) {
            return connection != null && !connection.isClosed();
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "Database connection test failed", e);
            return false;
        }
    }

    /**
     * Get connection pool status information
     *
     * @return Connection pool status as string
     */
    public static String getConnectionPoolStatus() {
        if (dataSource instanceof org.apache.commons.dbcp2.BasicDataSource) {
            org.apache.commons.dbcp2.BasicDataSource bds = (org.apache.commons.dbcp2.BasicDataSource) dataSource;
            return String.format("Pool Status - Active: %d, Idle: %d, Max: %d",
                    bds.getNumActive(), bds.getNumIdle(), bds.getMaxTotal());
        }
        return "Connection pool status not available";
    }
}
