package br.edu.fateczl.oraculo.model;

import jakarta.persistence.Column;
import jakarta.persistence.DiscriminatorValue;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import lombok.*;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * LSP (Liskov Substitution Principle)
 */
@Entity
@Getter
@Setter
@ToString
@AllArgsConstructor
@NoArgsConstructor
@Table(name = "mensagem_estudo")
@DiscriminatorValue("Estudo")

public class MensagemEstudo extends TipoMensagem {

    @Column(name = "frase", length = 1024 , nullable = false)
    private String frase;

    @Column(name = "autor", length = 250 , nullable = false)
    private String autor;

    @Column(name = "obra", length = 250 , nullable = false)
    private String obra;

}
