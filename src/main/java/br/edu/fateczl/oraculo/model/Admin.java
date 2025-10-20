package br.edu.fateczl.oraculo.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 */
@Entity
@Data
@AllArgsConstructor
@NoArgsConstructor
@Table(name = "admin")
public class Admin {

    @Id
    @Column (name = "id", nullable = false)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column (name = "usuario", length = 5, nullable = false )
    private String usuario;

    @Column (name = "senha", length = 8, nullable = false)
    private String senha;

}
