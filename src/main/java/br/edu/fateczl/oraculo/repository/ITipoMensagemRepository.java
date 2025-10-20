package br.edu.fateczl.oraculo.repository;

import br.edu.fateczl.oraculo.model.TipoMensagem;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * ISP (Interface Segregation Principle)
 */
@Repository
public interface ITipoMensagemRepository extends JpaRepository<TipoMensagem, Integer> {

    @Query("SELECT t FROM TipoMensagem t WHERE " +
            "(TYPE(t) = MensagemEstudo AND TREAT(t AS MensagemEstudo).frase = :frase) OR " +
            "(TYPE(t) = MensagemTrabalho AND TREAT(t AS MensagemTrabalho).frase = :frase) OR " +
            "(TYPE(t) = MensagemVidaPessoal AND TREAT(t AS MensagemVidaPessoal).frase = :frase)")
    TipoMensagem findByFrase(@Param("frase") String frase);

    @Query("SELECT t FROM TipoMensagem t")
    List<TipoMensagem> findTipoMensagem();

    @Query(value = "EXEC spSorteiaMensagem :tipo", nativeQuery = true)
    TipoMensagem spSorteiaMensagem(@Param("tipo") String tipo);

    List<TipoMensagem> findAllByOrderByTipo();

    List<TipoMensagem> findByTipo(String tipo);
}
