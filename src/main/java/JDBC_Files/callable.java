package JDBC_Files;

import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.DriverManager;

public class callable {
	public static void main(String[] args) throws Exception {
String driver="org.postgresql.Driver";
		
		String url="jdbc:postgresql://localhost:5432/MyInfo?user=postgres&password=root";
		
		
		Class.forName(driver);
		System.out.println("driver is loaded");
		
		Connection connection=DriverManager.getConnection(url);
		System.out.println("connection is created");
		
		String procedure="call new_class(?,?,?)";
		CallableStatement call = connection.prepareCall(procedure);
		System.out.println("Procedure Connected");
		
		call.setInt(1, 15013);
		call.setString(2, "Dada");
		call.setString(3, "Kaka");
		
		call.execute();
		System.out.println("Procedure Executed");
		
		connection.close();
		System.out.println("Connection closed");
		
		
	}

}
