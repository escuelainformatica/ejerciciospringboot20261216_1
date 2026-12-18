package cl.escuela.ejercicio20261216_1.service;

import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Map;

import cl.escuela.ejercicio20261216_1.model.Pais;

@Repository
public class PaisRepo {
    private final JdbcTemplate tpl;
    public PaisRepo(JdbcTemplate tpl) { this.tpl = tpl; }

    public List<Pais> listar() {
        var sql="select id,nombre from paises order by id";
        return(tpl.query(sql,(r,i)->new Pais(r.getLong(1),r.getString(2)) ));
    }    
    public Pais obtenerUsandoID(Long id) {
        var sql="select id,nombre from paises where id=?";
        List<Pais> resultado=tpl.query(sql,(r,i)->new Pais(r.getLong(1),r.getString(2)),id );
        if(resultado.size()==0) {
            return null;
        }
        return resultado.get(0);
    }  
    public void insertar(Pais pais) {
        // es un codigo no seguro porque se puede inyectar un codigo sql malicioso
        //var sql="insert into paises(nombre) values('"+pais.nombre()+"')";
        //tpl.execute(sql);
        var sql="insert into paises(nombre) values(?)";
        tpl.update(sql,pais.nombre());
    }
    public void actualizar(Pais pais) {
        var sql="update paises set nombre=? where id=?";
        tpl.update(sql,pais.nombre(),pais.id());
    }
    public Pais obtener(Map<String, String[]> parameters) {
        Long id=parameters.get("id")==null ? 0:Long.parseLong(parameters.get("id")[0]);
        String nombre=parameters.get("nombre")==null ? "" : parameters.get("nombre")[0];
        var pais=new Pais(id,nombre);
        return pais;
        
    }
}
