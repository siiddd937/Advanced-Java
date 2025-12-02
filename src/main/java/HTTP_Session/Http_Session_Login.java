package HTTP_Session;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@SuppressWarnings("serial")
@WebServlet("/HS_Login")
public class Http_Session_Login extends HttpServlet{
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String email=req.getParameter("user_email");
		String password = req.getParameter("user_password");
		
		PrintWriter writer = resp.getWriter();
		
		if (email.equals("siddheshdeshmukh505@gmail.com")&& password.equals("Sddeshmukh")) {
			
			HttpSession session = req.getSession();
			
			session.setAttribute("my_key","Siddhesh Deshmukh");
			
			
			RequestDispatcher requestDispatcher = req.getRequestDispatcher("/HS_Home_Page.jsp");
			requestDispatcher.forward(req, resp);
			
			
			
		} else {
			
			resp.setContentType("text/html");
			
			writer.print("Error! Credentials Not Match");
			
			RequestDispatcher requestDispatcher = req.getRequestDispatcher("/HS_Login_Page.jsp");
			
			requestDispatcher.include(req, resp);

		}
		
		
		
		
		
	}

}
