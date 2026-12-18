<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="org.springframework.web.context.WebApplicationContext" %>
<%@ page import="org.springframework.web.context.support.WebApplicationContextUtils" %>
<%@ page import="cl.escuela.ejercicio20261216_1.service.PaisRepo" %>
<%@ page import="cl.escuela.ejercicio20261216_1.model.Pais" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%
    WebApplicationContext springBoot = WebApplicationContextUtils.getRequiredWebApplicationContext(application);
    PaisRepo repo = springBoot.getBean(PaisRepo.class);
    var ingreso= request.getParameterMap(); // obtengo los valores ingresados por el usuario (como un mapa)
    var boton=ingreso.get("boton")==null?"":ingreso.get("boton")[0]; // del mapa, obtengo si el boton se ha presionado
    Pais pais=repo.obtener( ingreso); // transformo mapa -> objeto tipo pais
    if(boton.equals("agregar")) {  // solo lo ingreso si presiono el boton          
        repo.insertar(pais);
    }


    var paises=repo.listar();
    request.setAttribute("paises", paises); // para poder usar ${paises}
%>
<h1>Pagina con listar e insertar</h1>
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
            </tr>
        </c:forEach>
    </tbody>
</table>
<hr/>
<form method="post">
    id:<input type='text' id="id" name="id" value="0"/><br/>
    nombre:<input type='text' id="nombre" name="nombre" value=""/><br/>
    <button type="submit" name="boton" id="boton" value="agregar">agregar</button>
    
</form>