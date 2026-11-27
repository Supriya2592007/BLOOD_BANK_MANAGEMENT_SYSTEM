import java.sql.*;

public class DbConnection {
    public static Connection connect() throws SQLException {
        String url = System.getenv().getOrDefault(
                "BBMS_DB_URL", "jdbc:mysql://localhost:3306/blood_service_system");
        String userName = System.getenv().getOrDefault("BBMS_DB_USER", "root");
        String password = System.getenv().getOrDefault("BBMS_DB_PASSWORD", "Sai2007@))&");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException(
                    "MySQL JDBC driver not found. Add Connector/J to the application classpath.", e);
        }

        try {
            return DriverManager.getConnection(url, userName, password);
        } catch (SQLException e) {
            throw new SQLException(
                    "Unable to connect to MySQL at " + url + " as " + userName + ": " + e.getMessage(), e);
        }
    }
}
