package com.example.apicall.config;

import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.core.io.ClassPathResource;
import org.springframework.jdbc.datasource.init.ResourceDatabasePopulator;
import org.springframework.stereotype.Component;

import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.DatabaseMetaData;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.SQLException;

/**
 * Database initializer to execute SQL scripts on application startup
 */
@Component
@Slf4j
public class DatabaseInitializer implements ApplicationRunner {

    @Autowired
    private DataSource dataSource;

    @Override
    public void run(ApplicationArguments args) throws Exception {
        log.info("Starting database initialization...");

        // Check if tables already exist
        boolean tablesExist = checkIfTablesExist();

        if (!tablesExist) {
            log.info("Creating tables and inserting test data...");
            ResourceDatabasePopulator populator = new ResourceDatabasePopulator();
            
            // Add SQL scripts
            populator.addScript(new ClassPathResource("sql/create_tables.sql"));
            populator.addScript(new ClassPathResource("sql/insert_test_data.sql"));
            
            // Execute scripts
            populator.execute(dataSource);
            log.info("Database initialization completed successfully.");
        } else {
            log.info("Tables already exist, skipping initialization.");
        }
    }

    /**
     * Check if the required tables exist in the database
     * @return true if tables exist, false otherwise
     */
    private boolean checkIfTablesExist() {
        try (Connection connection = dataSource.getConnection();
             Statement statement = connection.createStatement()) {
            
            // Try to query the table to check if it exists
            statement.executeQuery("SELECT 1 FROM api_project WHERE 1 = 0");
            return true;
        } catch (SQLException e) {
            // If table doesn't exist, SQLException will be thrown
            return false;
        }
    }
}