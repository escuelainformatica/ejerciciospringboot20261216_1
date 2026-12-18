<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.springframework.web.context.WebApplicationContext" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>
<%@ page import="cl.escuela.ejercicio20261216_1.service.PaisRepo" %>
<%@ page import="cl.escuela.ejercicio20261216_1.model.Pais" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    // inyectando la clase repository
    WebApplicationContext springBoot = WebApplicationContextUtils.getRequiredWebApplicationContext(application);
    PaisRepo repo = springBoot.getBean(PaisRepo.class);

    Pais pais=repo.obtener( request.getParameterMap());
    repo.insertar(pais);


%>


<form method="post" action="/pais/insertarpost">
    nombre:<input type='text' name='nombre' value='<%=pais.nombre()%>'/><br/>
    <button type='submit' name="boton" value="agregar">agregar</button>
<form>

