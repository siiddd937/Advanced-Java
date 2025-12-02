package Demo_Project;

import java.io.IOException;
import java.io.PrintWriter;
import java.net.CookieHandler;
import java.sql.CallableStatement;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/Login_form")
public class Login_Page extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub

		String email = req.getParameter("user_email");
		String password = req.getParameter("user_password");
		
		PrintWriter writer = resp.getWriter();
		resp.setContentType("text/html");
		
		
		
		try {
			
			Connection connection=DB_Connection.getdbConnection();
						
			String select="Select * from user_data where email=? AND password=? ";
			PreparedStatement ps= connection.prepareCall(select);
			System.out.println("Statement Created");
			
			ps.setString(1, email);
			ps.setString(2, password);
			
			ResultSet executeQuery = ps.executeQuery();
			
			
			if (executeQuery.next()) {
				
				User user_details= new User();
				user_details.setName(executeQuery.getString("name"));
				user_details.setEmail(executeQuery.getString("email"));
				HttpSession session = req.getSession();
				session.setAttribute("session_users", user_details);
				
				RequestDispatcher rd = req.getRequestDispatcher("/Demo_Profile_Page.jsp");
				rd.forward(req, resp);
				
			} else {
				
				writer.print("<h3>*Error Password Didn't Matched </h3>");
				RequestDispatcher rd = req.getRequestDispatcher("/Demo_Login_Page.jsp");
				rd.include(req, resp);
			}
			
			
			
		} catch (Exception e) {
			e.printStackTrace();
			writer.print("<h3>*Exception Occurred : "+e.getMessage() +" </h3>");
			RequestDispatcher rd = req.getRequestDispatcher("/Demo_Login_Page.jsp");
			rd.include(req, resp);
		}
		
		
		
		
		
	}

}
