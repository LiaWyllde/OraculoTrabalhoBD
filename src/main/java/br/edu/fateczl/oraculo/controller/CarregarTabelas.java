package br.edu.fateczl.oraculo.controller;


import br.edu.fateczl.oraculo.model.MensagemEstudo;
import br.edu.fateczl.oraculo.model.MensagemTrabalho;
import br.edu.fateczl.oraculo.model.MensagemVidaPessoal;
import br.edu.fateczl.oraculo.repository.ITipoMensagemRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Component;
import org.springframework.util.ResourceUtils;

import java.io.*;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * DIP (Dependency Inversion Principle)
 */
@Component
public class CarregarTabelas {
    @Autowired
    ITipoMensagemRepository tipoMensagem;


    public void checaTabelas() {
        if (tipoMensagem.findByTipo("Estudo").isEmpty()) {
            try {
                carregarMensagensEstudo();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        if (tipoMensagem.findByTipo("Trabalho").isEmpty()) {
            try {
                carregarMensagensTrabalho();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }

        if (tipoMensagem.findByTipo("VidaPessoal").isEmpty()) {
            try {
                carregarMensagensVidaPessoal();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    private void carregarMensagensEstudo() throws IOException {
        File file = ResourceUtils.getFile("classpath:txts/estudos.txt");
        try (FileInputStream fluxo = new FileInputStream(file); InputStreamReader reader = new InputStreamReader(fluxo); BufferedReader buffer = new BufferedReader(reader)) {
            String linha;
            while ((linha = buffer.readLine()) != null) {
                String[] dados = linha.split(";");

                MensagemEstudo estudo = new MensagemEstudo();
                estudo.setFrase(dados[0]);
                estudo.setAutor(dados[1]);
                estudo.setObra(dados[2]);

                tipoMensagem.save(estudo);
            }
        }
    }

    private void carregarMensagensTrabalho() throws IOException {
        File file = ResourceUtils.getFile("classpath:txts/trabalho.txt");
        try (FileInputStream fluxo = new FileInputStream(file); InputStreamReader reader = new InputStreamReader(fluxo); BufferedReader buffer = new BufferedReader(reader)) {
            String linha;
            while ((linha = buffer.readLine()) != null) {
                String[] dados = linha.split(";");

                MensagemTrabalho trabalho = new MensagemTrabalho();
                trabalho.setFrase(dados[0]);
                trabalho.setAutor(dados[1]);
                trabalho.setObra(dados[2]);

                tipoMensagem.save(trabalho);
            }
        }
    }

    private void carregarMensagensVidaPessoal() throws IOException {
        File file = ResourceUtils.getFile("classpath:txts/vidapessoal.txt");
        try (FileInputStream fluxo = new FileInputStream(file); InputStreamReader reader = new InputStreamReader(fluxo); BufferedReader buffer = new BufferedReader(reader)) {
            String linha;
            while ((linha = buffer.readLine()) != null) {
                String[] dados = linha.split(";");

                MensagemVidaPessoal vidaPessoal = new MensagemVidaPessoal();
                vidaPessoal.setFrase(dados[0]);
                vidaPessoal.setAutor(dados[1]);
                vidaPessoal.setObra(dados[2]);

                tipoMensagem.save(vidaPessoal);
            }
        }
    }
}
