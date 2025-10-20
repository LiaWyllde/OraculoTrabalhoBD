package br.edu.fateczl.oraculo.repository;


import br.edu.fateczl.oraculo.model.Candidato;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * ISP (Interface Segregation Principle)
 */
@Repository
public interface ICandidatoRepository extends JpaRepository<Candidato, Integer> {
    List<Candidato> findByBairroOrderByBairroAsc(String bairro);
    List<Candidato> findByCursoInteresseOrderByCursoInteresseAsc(String curso);

    List<Candidato> findAllByOrderByCursoInteresseAsc();
    List<Candidato> findAllByOrderByBairroAsc();

    @Query(value = "SELECT TOP 10 * FROM Candidato c ORDER BY c.data_cadastro DESC", nativeQuery = true)
    List<Candidato> findTop10ByOrderByDataCadastroDesc();

    @Query(value = "SELECT TOP 10 * FROM Candidato c ORDER BY c.data_cadastro", nativeQuery = true)
    List<Candidato> findTop10ByOrderByDataCadastroAsc();

}
