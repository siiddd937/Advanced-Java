package JDBC_Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class Insert {
	
	public static void main(String[] args) throws Exception {
		
		//Step 1
		String driver="org.postgresql.Driver";		
		String url="jdbc:postgresql://localhost:5432/MyInfo?user=postgres&password=root";
		
		//Step 2
		Class.forName(driver);
		System.out.println("driver is loaded");
		
		//Step 3
		Connection connection=DriverManager.getConnection(url);
		System.out.println("connection is created");
		
		//Step 4
		Statement stm=connection.createStatement();
		System.out.println("Statement is  created");
		
		//Step 5
		String insert="INSERT INTO secnd_p1 (id, name,location) VALUES (103, 'Sakku', 'Roha')";
		System.out.println("Query Created");
		
		//Step 6
		stm.executeUpdate(insert);
		System.out.println("Query Inserted");
		
		//Step 7
		connection.close();
		System.out.println("Connection is closed");

		
			
	}

}
