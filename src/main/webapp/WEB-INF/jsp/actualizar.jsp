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
    var ingreso= request.getParameterMap(); 
    var boton=ingreso.get("boton")==null?"":ingreso.get("boton")[0]; // del mapa, obtengo si el boton se ha presionado
    

    Pais pais=new Pais(0L,"");
    if(boton.equals("agregar")) {
        pais=repo.obtener( ingreso);
        repo.actualizar(pais);
        out.println("<script>");
        out.println("window.location.replace('http://localhost:8080/pais?mensaje=datos actualizados');");
        out.println("</script>");
    } else { /// http://localhost:8080/pais/actualizar?campo=*
        Long campo=ingreso.get("num")==null?0:Long.parseLong(ingreso.get("num")[0]);
        pais=repo.obtenerUsandoID(campo);

    }
%>


<form method="post">
    nombre:<input type='text' name='nombre' value='<%=pais.nombre()%>'/><br/>
    <button type='submit' name="boton" value="agregar">agregar</button>
<form>

