package HTTP_Session;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/Http_Session_Logout")
public class Http_Session_Logout extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		HttpSession session = req.getSession();
		
		session.invalidate();
		
		RequestDispatcher requestDispatcher = req.getRequestDispatcher("/HS_Login_Page.jsp");
		requestDispatcher.forward(req, resp);
		
		
	}
}
