package JDBC_Files;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class update {

	public static void main(String[] args) throws Exception {
		
		//Step1
		String driver="org.postgresql.Driver";
		String url="jdbc:postgresql://localhost:5432/MyInfo?user=postgres&password=root";
		
		//Step2
		Class.forName(driver);
		System.out.println("Driver Loaded");
		
		//Step3
		Connection connection = DriverManager.getConnection(url);
		System.out.println("Connection Created");
		
		//Step4
		Statement statement = connection.createStatement();
		System.out.println("Statement connected");
		
		//Step5
		String update="update secnd_p1 set name='Sakshi' where id=103";
		System.out.println("Query uploaded");
		
		//Step6
		statement.executeUpdate(update);
		System.out.println("Query Executed");
		
		//Step7
		connection.close();
		System.out.println("Connection Closed");
	}
}
