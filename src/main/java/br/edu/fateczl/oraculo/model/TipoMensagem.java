package br.edu.fateczl.oraculo.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * OCP (Open/Closed Principle)
 */
@Data
@Entity
@AllArgsConstructor
@NoArgsConstructor
@Table(name = "tipo_mensagem")
@Inheritance(strategy = InheritanceType.JOINED)
@DiscriminatorColumn(name = "tipo", discriminatorType = DiscriminatorType.STRING)

public class TipoMensagem {

    @Id
    @Column(name = "id", nullable = false)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "tipo", length = 100, nullable = false, insertable = false, updatable = false)
    private String tipo;

}
