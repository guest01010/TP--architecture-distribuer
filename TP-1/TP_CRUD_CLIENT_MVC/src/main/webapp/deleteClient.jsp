<%@ page import="com.estn.Controller.ClientController" %>
<%
    ClientController controller = new ClientController();
    String idStr = request.getParameter("id");
    if(idStr != null) {
        controller.deleteClient(Integer.parseInt(idStr));
    }
    response.sendRedirect("index.jsp");
%>
