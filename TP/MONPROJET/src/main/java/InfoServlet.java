

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Map;


@WebServlet("/InfoServlet")
public class InfoServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		

		response.setContentType("text/html;charset=UTF-8");
		        PrintWriter out = response.getWriter();

		        out.println("<html><body>");
		        out.println("<h2>Informations sur la requête</h2>");

		        out.println("<ul>");
		        out.println("<li>Type mime de la requête : " + request.getContentType() + "</li>");
		        out.println("<li>Protocole : " + request.getProtocol() + "</li>");
		        out.println("<li>Adresse IP du client : " + request.getRemoteAddr() + "</li>");
		        out.println("<li>Nom du client : " + request.getRemoteHost() + "</li>");
		        out.println("<li>Nom du serveur : " + request.getServerName() + "</li>");
		        out.println("<li>Port du serveur : " + request.getServerPort() + "</li>");
		        out.println("<li>Scheme : " + request.getScheme() + "</li>");
		        out.println("</ul>");

		        out.println("<h3>Liste des paramètres :</h3>");
		        out.println("<ul>");

		        for (Map.Entry<String, String[]> p : request.getParameterMap().entrySet()) {
		            out.println("<li>nom : " + p.getKey() + " : valeur : " + p.getValue()[0] + "</li>");
		        }

		        out.println("</ul>");

		        out.println("</body></html>");
		    }
		
		
		
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

		doGet(request, response);
	}

}
