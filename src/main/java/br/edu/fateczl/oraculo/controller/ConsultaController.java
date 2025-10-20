package br.edu.fateczl.oraculo.controller;

import br.edu.fateczl.oraculo.model.TipoMensagem;
import br.edu.fateczl.oraculo.repository.ITipoMensagemRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

import java.io.*;
import java.util.Map;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * DIP (Dependency Inversion Principle)
 */
@Controller
public class ConsultaController {

    @Autowired
    ITipoMensagemRepository tipoMensagem;

    @Autowired
    CarregarTabelas tabelas;

    @GetMapping("/consulta")
    @Transactional
    public ModelAndView consultaGet(@RequestParam Map<String, String> params, ModelMap model) {
        tabelas.checaTabelas();

        return new ModelAndView("consulta");
    }

    @PostMapping("/consulta")
    public ModelAndView consultaPost(@RequestParam Map<String, String> params, ModelMap model) {
        TipoMensagem mensagem;
        String botao = params.get("botao");

        switch (botao) {
            case "Trabalho":
                mensagem = tipoMensagem.spSorteiaMensagem("Trabalho");
                break;
            case "Vida Pessoal":
                mensagem = tipoMensagem.spSorteiaMensagem("VidaPessoal");
                break;
            case "Estudo":
                mensagem = tipoMensagem.spSorteiaMensagem("Estudo");
                break;
            default:
                return new ModelAndView("consulta");
        }


        model.addAttribute("mensagem", mensagem);
        return new ModelAndView("consulta", model);
    }

}
