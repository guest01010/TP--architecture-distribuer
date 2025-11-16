

import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class ServletContextServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String webmaster = getServletContext().getInitParameter("webmaster");
        String email = getServletContext().getInitParameter("email");

        out.println("<html>");
        out.println("<head><title>Paramètres du contexte</title></head>");
        out.println("<body>");
        out.println("<h1>Paramètres d'initialisation du contexte</h1>");
        out.println("<p>Webmaster : " + webmaster + "</p>");
        out.println("<p>Email : " + email + "</p>");
        out.println("</body></html>");
    }
}
