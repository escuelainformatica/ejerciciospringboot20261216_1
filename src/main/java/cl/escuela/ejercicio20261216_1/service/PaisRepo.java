package cl.escuela.ejercicio20261216_1.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.List;
import cl.escuela.ejercicio20261216_1.model.Pais;

@Repository
public class PaisRepo {
    private final JdbcTemplate tpl;
    public PaisRepo(JdbcTemplate tpl) { this.tpl = tpl; }

    public List<Pais> listar() {
        var sql="select id,nombre from paises order by id";
        return(tpl.query(sql,(r,i)->new Pais(r.getLong(1),r.getString(2)) ));
    }    
}
