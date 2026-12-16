package cl.escuela.ejercicio20261216_1.service;

import java.util.List;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;

import cl.escuela.ejercicio20261216_1.model.Customer;
// es el que hace la operacion a la base de datos (clase de servicio de la base de datos)
@Repository
public class CustomerRepository { // en ninguna parte hago cr=new CustomerRepository();
    private final JdbcTemplate tpl;
    public CustomerRepository(JdbcTemplate tpl) { this.tpl = tpl; }
    public List<Customer> listAll() { 
        return tpl.query("SELECT id, first_name, last_name FROM customer", (r, n) -> new Customer(r.getLong(1), r.getString(2), r.getString(3))); 
    }
}
