package br.edu.fateczl.oraculo.repository;


import br.edu.fateczl.oraculo.model.Admin;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.query.Procedure;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;


/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * ISP (Interface Segregation Principle)
 */
@Repository
public interface IAdminRepository extends JpaRepository<Admin, Integer> {

    @Procedure(procedureName = "spLogin")
    String spLogin(@Param("usuario") String usuario, @Param("senha") String senha);

}
