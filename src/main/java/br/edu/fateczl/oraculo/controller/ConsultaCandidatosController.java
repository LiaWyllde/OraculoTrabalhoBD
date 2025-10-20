package br.edu.fateczl.oraculo.controller;

import br.edu.fateczl.oraculo.model.Candidato;
import br.edu.fateczl.oraculo.repository.ICandidatoRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * DIP (Dependency Inversion Principle)
 */
@Controller
@RequestMapping("/admin/consultaCandidatos")
public class ConsultaCandidatosController {

    @Autowired
    ICandidatoRepository repository;

    @GetMapping
    public ModelAndView consultaGet(HttpSession session) {
        if (session.getAttribute("usuario") == null) {
            return new ModelAndView("redirect:/admin/login");
        }
        return new ModelAndView("consultaCandidatos");
    }

    @PostMapping
    public ModelAndView consultaPost(@RequestParam Map<String, String> params, ModelMap model) {
        String botaoListarBairro = params.get("botaoListarBairro");
        String botaoListarCurso = params.get("botaoListarCurso");
        String botaoBuscarBairro = params.get("botaoBuscarBairro");
        String botaoBuscarCurso = params.get("botaoBuscarCurso");
        String botaoListarPrimeiros = params.get("botaoListarPrimeiros");
        String botaoListarUltimos = params.get("botaoListarUltimos");


        List<Candidato> candidatos = new ArrayList<>();

        String curso = params.get("curso");
        String bairro = params.get("bairro");

        if (botaoListarBairro != null){
            candidatos = repository.findAllByOrderByBairroAsc();
        }

        if(botaoListarCurso != null){
            candidatos = repository.findAllByOrderByCursoInteresseAsc();
        }

        if(botaoBuscarBairro != null){
            candidatos = repository.findByBairroOrderByBairroAsc(bairro);
        }

        if(botaoBuscarCurso != null){
            candidatos = repository.findByCursoInteresseOrderByCursoInteresseAsc(curso);
        }

        if(botaoListarPrimeiros != null){
            candidatos = repository.findTop10ByOrderByDataCadastroAsc();
        }

        if(botaoListarUltimos != null) {
            candidatos = repository.findTop10ByOrderByDataCadastroDesc();
        }

        model.addAttribute("candidatos", candidatos);

        return new ModelAndView("consultaCandidatos");
    }
}
