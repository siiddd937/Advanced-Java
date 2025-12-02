package Demo_Project;

import java.sql.Connection;
import java.sql.DriverManager;

public class DB_Connection  {
	
	
	
	public static Connection getdbConnection() throws Exception 
	{
		Connection connection=null;
		
		String driver= "org.postgresql.Driver";
		String url="jdbc:postgresql://localhost:5432/Advanced_Java_Demo_Project?user=postgres&password=root";
		
		Class.forName(driver);
		System.out.println("driver is loaded");
		
		connection=DriverManager.getConnection(url);
		System.out.println("connection is created");
		
		
		return connection;
		
		
		
	}

}
