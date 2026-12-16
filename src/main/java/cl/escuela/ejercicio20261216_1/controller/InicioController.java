package cl.escuela.ejercicio20261216_1.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import cl.escuela.ejercicio20261216_1.model.Customer;
import cl.escuela.ejercicio20261216_1.service.CustomerRepository;

@Controller
public class InicioController {

    // inyecta el objeto que esta en spring boot.    Spring boot se dedica a crearlo.
    private final CustomerRepository customerRepository;

    public InicioController(CustomerRepository customerRepository) {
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

}
