package Demo_Project;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/RegisterServlet")
public class Registration_Page extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String name = req.getParameter("user_name");
		String email = req.getParameter("user_email");
		String password= req.getParameter("user_password");
		String confirmPassword= req.getParameter("user_confirm_password");
		
		PrintWriter out = resp.getWriter();
		resp.setContentType("text/html");
		
		try {
			
			if (password.equals(confirmPassword) && name.length()>10 && email.length()>8 ) {
				
				Connection connection=DB_Connection.getdbConnection();
				
				String insert="Insert into user_data values(?,?,?)";
				PreparedStatement statement = connection.prepareStatement(insert);
				
				statement.setString(1, name);
				statement.setString(2, email);
				statement.setString(3, password);
				
				int temp= statement.executeUpdate();
				
				if(temp>0)
				{
					req.setAttribute("Success_reply","Registered Successfully");					
					RequestDispatcher requestDispatcher = req.getRequestDispatcher("/Demo_Login_Page.jsp");
					requestDispatcher.include(req, resp);
					System.out.println("Data is Inserted Successfully");
					
					
				}
				else {
					req.setAttribute("Error_reply","*User Not Registered Successfully");
					
					
					RequestDispatcher requestDispatcher = req.getRequestDispatcher("/Demo_Registration_Page.jsp");
					requestDispatcher.include(req, resp);
				}
			}
			
			else {
				
				req.setAttribute("Error_reply","*Credentials are Wrong");
				
				RequestDispatcher requestDispatcher = req.getRequestDispatcher("/Demo_Registration_Page.jsp");
				requestDispatcher.include(req, resp);
			}			
			
			
		} catch (Exception e) {
			e.printStackTrace();
			req.setAttribute("Error_reply","Exception Occurred : "+e.getMessage());
			RequestDispatcher requestDispatcher = req.getRequestDispatcher("/Demo_Registration_Page.jsp");
			requestDispatcher.include(req, resp);
		}		
		
		
	}

}
