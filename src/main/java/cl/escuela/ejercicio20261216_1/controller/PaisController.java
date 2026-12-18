package cl.escuela.ejercicio20261216_1.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import cl.escuela.ejercicio20261216_1.model.Customer;
import cl.escuela.ejercicio20261216_1.service.CustomerRepository;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestBody;



@Controller
public class PaisController {

    // inyecta el objeto que esta en spring boot.    Spring boot se dedica a crearlo.
    private final CustomerRepository customerRepository;

    public PaisController(CustomerRepository customerRepository) {
        this.customerRepository = customerRepository;
    }

    @GetMapping("/") // http://localhost:8080/
    public String home() {
        //var datos=customerRepository.listAll();

        return "index"; // Resolves to /WEB-INF/jsp/index.jsp
    }
    @GetMapping("/pais")
    public String pais() {
        return "pais"; //  /WEB-INF/jsp/pais.jsp
    }
    @GetMapping("/pais/insertar")
    public String insertar() {
        return "insertar"; //  /WEB-INF/jsp/insertar.jsp
    }
    @PostMapping("/pais/insertarpost")
    public String insertarPost() {
        // 1) colectar los datos
        // 2) insertar en la base
        return "insertar"; //  /WEB-INF/jsp/insertar.jsp
    }
    
    @RequestMapping("/pais/actualizar") // para get y post.
    public String actualizar() {
        return "actualizar"; //  /WEB-INF/jsp/actualizar.jsp
    }
    @RequestMapping("/pais/listarinsertar")
    public String getMethodName() {
        return "listarinsertar";
    }
    
   

    
    

}
