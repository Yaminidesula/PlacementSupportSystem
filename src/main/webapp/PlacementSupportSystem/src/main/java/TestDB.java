import java.sql.Connection;
import java.sql.DriverManager;

public class TestDB {
    public static void main(String[] args) {
        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect (change DB name, user, and password to yours)
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/placementsystem",
                "root",
                "2005"
            );

            System.out.println("✅ Connection Successful!");
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
