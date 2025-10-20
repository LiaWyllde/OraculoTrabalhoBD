package br.edu.fateczl.oraculo.model;


import jakarta.persistence.*;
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
@Table(name = "mensagem_trabalho")
@DiscriminatorValue("Trabalho")

public class MensagemTrabalho extends TipoMensagem {

    @Column(name = "frase", length = 1024 , nullable = false)
    private String frase;

    @Column(name = "autor", length = 250 , nullable = false)
    private String autor;

    @Column(name = "obra", length = 250 , nullable = false)
    private String obra;

}
