
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;


@WebServlet("/SimpleServlet")
public class SimpleServlet extends HttpServlet implements jakarta.servlet.Servlet {
	private static final long serialVersionUID = 1L;
       

    public SimpleServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
		
	}
	@Override
    public void service(ServletRequest request, ServletResponse response)
            throws ServletException, IOException {

        // Définir le type de contenu
        response.setContentType("text/html; charset=UTF-8");

        // Écrire la réponse HTML
        PrintWriter out = response.getWriter();
        out.println("<!DOCTYPE html>");
        out.println("<html><head><title>Simple Servlet</title></head><body>");
        out.println("<h1>Bonjour à tous</h1>");
        out.println("<p>tp2 fonctionne bien</p>");
        out.println("</body></html>");
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}