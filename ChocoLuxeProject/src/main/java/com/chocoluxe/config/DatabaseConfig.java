package com.chocoluxe.config;

import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.jdbc.datasource.DriverManagerDataSource;

import javax.sql.DataSource;

/**
 * Database configuration class.
 * Provides DataSource bean for dependency injection into DAO classes.
 */
@Configuration
public class DatabaseConfig {

    /**
     * Creates and configures MySQL DataSource.
     * Change these values to match your MySQL installation.
     */
    @Bean
    public DataSource dataSource() {
        // Raw DB connection
        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
        dataSource.setUrl(
                "jdbc:mysql://localhost:3306/chocoluxe_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true");
        dataSource.setUsername("root");
        dataSource.setPassword("root"); // CHANGE THIS to your MySQL root password

        return dataSource;
    }
}
