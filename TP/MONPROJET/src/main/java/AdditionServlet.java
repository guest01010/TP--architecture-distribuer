
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addition")
public class AdditionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

   
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();
        afficherFormulaire(out, null);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String aParam = request.getParameter("a");
        String bParam = request.getParameter("b");

        Integer resultat = null;

        try {
            int a = Integer.parseInt(aParam);
            int b = Integer.parseInt(bParam);
            resultat = a + b;
        } catch (NumberFormatException e) {

        }

        afficherFormulaire(out, resultat);
    }


    private void afficherFormulaire(PrintWriter out, Integer resultat) {
        out.println("<html>");
        out.println("<head><title>Calculatrice d'addition</title></head>");
        out.println("<body>");
        out.println("<h2>Calculatrice d'addition</h2>");

        if (resultat != null) {
            out.println("<p>Résultat : <b>" + resultat + "</b></p>");
        }

        out.println("<form method='POST' action='addition'>");
        out.println("A : <input type='text' name='a'><br><br>");
        out.println("B : <input type='text' name='b'><br><br>");
        out.println("<input type='submit' value='Additionner'>");
        out.println("</form>");
        out.println("</body></html>");
    }
}
