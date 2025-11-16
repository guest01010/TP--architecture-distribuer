<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Calculette JSP</title>
</head>
<body>
    <h2>Calculette JSP</h2>

    <form method="get" action="calculet.jsp">
        <label>numero  1 : </label>
        <input type="text" name="num1" required><br><br>

        <label>numero 2 : </label>
        <input type="text" name="num2" required><br><br>

        <label>Opération : </label>
        <select name="operation">
            <option value="add">+</option>
            <option value="sub">-</option>
            <option value="mul">*</option>
            <option value="div">/</option>
        </select><br><br>

        <input type="submit" value="Calculer">
    </form>

    <%
        String num1 = request.getParameter("num1");
        String num2 = request.getParameter("num2");
        String operation = request.getParameter("operation");

        if (num1 != null && num2 != null && operation != null) {
            try {
                double a = Integer.parseInt(num1);
                double b = Integer.parseInt(num2);
                double result = 0;

                switch (operation) {
                    case "add": result = a + b; break;
                    case "sub": result = a - b; break;
                    case "mul": result = a * b; break;
                    case "div": 
                        if (b != 0) result = a / b;
                        else out.print("<p style='color:red'>Erreur : division par zéro !</p>");
                        break;
                }
    %>
                <h3>Résultat : <%= result %></h3>
    <%
            } catch (NumberFormatException e) {
                out.print("<p style='color:red'>Veuillez entrer des nombres valides.</p>");
            }
        }
    %>
</body>
</html>
