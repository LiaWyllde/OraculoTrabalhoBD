package br.edu.fateczl.oraculo.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 */
@Data
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "candidato")
public class Candidato {

    @Id
    @Column(name = "id", nullable = false)
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "nome", length = 250, nullable = false)
    private String nome;

    @Column(name = "email", length = 100, nullable = false)
    private String email;

    @Column(name = "telefone", length = 11, nullable = false)
    private String telefone;

    @Column(name = "bairro", length = 100, nullable = false)
    private String bairro;

    @Column(name = "curso_interesse", length = 100, nullable = false)
    private String cursoInteresse;

    @Column(name = "data_cadastro", nullable = false)
    private LocalDateTime dataCadastro;

    public String getDataCadastroFormatada() {
        DateTimeFormatter formatter = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm:ss");
        return dataCadastro != null ? dataCadastro.format(formatter) : "";
    }
}
