<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.springframework.web.context.WebApplicationContext" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>
<%@ page import="cl.escuela.ejercicio20261216_1.service.PaisRepo" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<%
    // inyectando la clase repository
    WebApplicationContext springBoot = WebApplicationContextUtils.getRequiredWebApplicationContext(application);
    PaisRepo repo = springBoot.getBean(PaisRepo.class);

    var paises=repo.listar();
    request.setAttribute("paises", paises); // para poder usar ${paises}
    var ingreso= request.getParameterMap(); 
    var mensaje=ingreso.get("mensaje")==null?"":ingreso.get("mensaje")[0];
%>
<a href='/pais/insertar'>insertar</a><br/>
<h1><%=mensaje%></h1>
<table border="1">
    <thead>
        <tr>
            <th>id</th>
            <th>nombre</th>
        </tr>
    </thead>
    <tbody> 
        <c:forEach var="pais" items="${paises}">
            <tr>
                <td>${pais.id}</td>
                <td>${pais.nombre}</td>
                <td><a href='/pais/actualizar?num=${pais.id}'>editar</a></td>
            </tr>
        </c:forEach>
    </tbody>
</table>
