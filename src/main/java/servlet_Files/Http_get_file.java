package servlet_Files;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@SuppressWarnings("serial")
@WebServlet("/read")
public class Http_get_file extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
System.out.println("Read The Data from JSP Form --> ");
		
		String name= req.getParameter("user_name");
		String email= req.getParameter("user_email");
		String address= req.getParameter("user_address");
		String password=req.getParameter("user_password");
		
		System.out.println(name);
		System.out.println(email);
		System.out.println(address);
		
		PrintWriter printWriter = resp.getWriter();
//		printWriter.print("<html><body>");
//		printWriter.print("<h2>--- User Details ---</h2>");
//		printWriter.print("<h2> Name : "+ name + "</h2>");
//		printWriter.print("<h2> Email : "+ email + "</h2>");
//		printWriter.print("<h2> Address : "+ address + "</h2>");
//		printWriter.print("</body></html>");
		
		printWriter.println("---User Details---");
		printWriter.println("Name : "+name);
		printWriter.println("Email : "+email);
		printWriter.println("Address: "+address);
		
		
		
		
		
		
	}

}
