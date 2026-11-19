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

    private static final String DEFAULT_DB_URL =
            "jdbc:mysql://localhost:3306/chocoluxe_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
    private static final String DEFAULT_DB_USER = "root";

    /**
     * Creates and configures MySQL DataSource.
     * Reads connection settings from the environment. The URL and username have
     * local-development defaults, but the password must always be supplied.
     */
    @Bean
    public DataSource dataSource() {
        String password = System.getenv("DB_PASSWORD");
        if (password == null || password.trim().isEmpty()) {
            throw new IllegalStateException(
                    "DB_PASSWORD environment variable is required and must not be empty");
        }

        DriverManagerDataSource dataSource = new DriverManagerDataSource();
        dataSource.setDriverClassName("com.mysql.cj.jdbc.Driver");
        dataSource.setUrl(environmentValueOrDefault("DB_URL", DEFAULT_DB_URL));
        dataSource.setUsername(environmentValueOrDefault("DB_USER", DEFAULT_DB_USER));
        dataSource.setPassword(password);

        return dataSource;
    }

    private String environmentValueOrDefault(String name, String defaultValue) {
        String value = System.getenv(name);
        return value == null || value.trim().isEmpty() ? defaultValue : value;
    }
}
