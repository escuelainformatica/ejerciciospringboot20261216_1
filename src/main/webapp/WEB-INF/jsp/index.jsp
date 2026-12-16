<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.springframework.web.context.WebApplicationContext" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>
<%@ page import="cl.escuela.ejercicio20261216_1.service.CustomerRepository" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<h1>hola mundo</h1>

<%
    // inyectando la clase repository
    WebApplicationContext ctx = WebApplicationContextUtils.getRequiredWebApplicationContext(application);
    CustomerRepository repo = ctx.getBean(CustomerRepository.class);
    
    // Fetch data and expose it to JSTL / EL tags on the page
    var items=repo.listAll();
    request.setAttribute("items", items);
%>
<h2>listado:</h2>
<c:forEach var="item" items="${items}">
    <p>${item.firstName} ${item.lastName}</p>
</c:forEach>


<%
int entero=20;
System.out.println(entero);
String nombre="John doe";
System.out.println(nombre);
%>
<p>el nombre es: <%=nombre %></p>
