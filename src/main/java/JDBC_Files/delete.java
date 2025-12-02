package JDBC_Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class delete {

	public static void main(String[] args) throws Exception {
		
		String driver="org.postgresql.Driver";
		String url="jdbc:postgresql://localhost:5432/MyInfo";
		String user="postgres";
		String password="root";
		
		Class.forName(driver);
		System.out.println("Driver Loaded");
		
		Connection connection = DriverManager.getConnection(url,user,password);
		System.out.println("Connection Created");
		
		Statement statement = connection.createStatement();
		System.out.println("Statement connected");
		
		String delete="delete from secnd_p1 where id=103";
		System.out.println("Query uploaded");
		
		statement.executeUpdate(delete);
		System.out.println("Query Executed");
		
		connection.close();
		System.out.println("Connection Closed");
		
		
	}
}
