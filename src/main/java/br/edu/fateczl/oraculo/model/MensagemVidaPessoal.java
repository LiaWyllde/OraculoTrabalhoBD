package br.edu.fateczl.oraculo.model;

import jakarta.persistence.*;
import lombok.*;


/*
Aplicacao do SOLID
    SRP (Single Responsibility Principle)
    LSP (Liskov Substitution Principle)
 */

@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "mensagem_vida_pessoal")
@Getter
@Setter
@ToString
@DiscriminatorValue("VidaPessoal")

public class MensagemVidaPessoal extends TipoMensagem {

    @Column(name = "frase", length = 1024, nullable = false)
    private String frase;

    @Column(name = "autor", length = 250, nullable = false)
    private String autor;

    @Column(name = "obra", length = 250, nullable = false)
    private String obra;

}
