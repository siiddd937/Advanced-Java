package servlet_Files;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.GenericServlet;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebServlet;

@WebServlet("/generic_read")
public class Generic_File extends GenericServlet {

	@Override
	public void service(ServletRequest req, ServletResponse res) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		System.out.println("Read The Data from JSP Form --> ");
		
		String name= req.getParameter("user_name");
		String email= req.getParameter("user_email");
		String address= req.getParameter("user_address");
		
		PrintWriter printWriter = res.getWriter();
		printWriter.print("<html><body>");
		printWriter.print("<h2>--- User Details ---</h2>");
		printWriter.print("<h2> Name : "+ name + "</h2>");
		printWriter.print("<h2> Email : "+ email + "</h2>");
		printWriter.print("<h2> Address : "+ address + "</h2>");
		printWriter.print("</body></html>");
		
		
	}

}
