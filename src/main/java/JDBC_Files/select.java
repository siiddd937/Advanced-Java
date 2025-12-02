package JDBC_Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class select {
public static void main(String[] args) throws Exception {
		
		String driver="org.postgresql.Driver";
		
		String url="jdbc:postgresql://localhost:5432/MyInfo?user=postgres&password=root";
		
		
		Class.forName(driver);
		System.out.println("driver is loaded");
		
		Connection connection=DriverManager.getConnection(url);
		System.out.println("connection is created");
		
		Statement stm=connection.createStatement();
		System.out.println("Statement is  created");
		
		String select="Select * from secnd_p1";
		System.out.println("Query Inserted");
		
		ResultSet resultSet = stm.executeQuery(select);
		System.out.println("Query Executed");
		
		while (resultSet.next()) {
			int id=resultSet.getInt("id");
			String name=resultSet.getString("name");
			String location=resultSet.getString("location");
			System.out.println("id = "+id+ ",name = "+name+ ",location = "+location);
		}
		
		System.out.println("This IDssss Lovesssss each otherrrrrrr!!!!!!");
		
		
		
		connection.close();
		System.out.println("Connection is closed");

		
			
	}

}
