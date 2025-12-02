package JDBC_Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class prepare_statement {
	
	public static void main(String[] args) {
		
		String driver="org.postgresql.Driver";
		String url="jdbc:postgresql://localhost:5432/MyInfo?user=postgres&password=root";
		
		
		try {
			Class.forName(driver);
			System.out.println("Driver Loaded");
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		try(Connection connection= DriverManager.getConnection(url))
		{
			System.out.println("Connection Created");
			
			String insert="Insert into secnd_p1 values(?,?,?)";
			PreparedStatement statement = connection.prepareStatement(insert);
			
			statement.setInt(1, 103);
			statement.setString(2, "Sakshi");
			statement.setString(3, "Pune");
			
			System.out.println("Query Uploaded");
			
			
			statement.execute();
			System.out.println("Query Executed");
			
			connection.close();
			System.out.println("connection closed");
			
			
			
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
