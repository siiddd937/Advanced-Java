package Internal_RequestForward;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/DisptachRead")
public class RequestDisptacher extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
		String email = req.getParameter("user_email");
		String password =req.getParameter("user_password");
		
		PrintWriter writer = resp.getWriter();
			
		
		if (email.equals("siddheshdeshmukh505@gmail.com")&&password.equals("Sddeshmukh")) {
			RequestDispatcher rd1= req.getRequestDispatcher("/index.jsp");
			 
			rd1.forward(req, resp); // forward will only forward the page.
			
			
		} else {
			resp.setContentType("text/html"); //because o/p shows html code and we want only text in print
			writer.print("<h2>Incorrect credentials</h2>");
			RequestDispatcher rd2 = req.getRequestDispatcher("/Request_Dispatecher_Test.jsp");
			rd2.include(req, resp); // include will forward both page and other components like print() statement.
			
		}
		
	}

}
