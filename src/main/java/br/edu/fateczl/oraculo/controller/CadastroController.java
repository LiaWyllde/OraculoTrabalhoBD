package br.edu.fateczl.oraculo.controller;


import br.edu.fateczl.oraculo.model.Candidato;
import br.edu.fateczl.oraculo.repository.ICandidatoRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import java.time.LocalDateTime;
import java.util.Map;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * DIP (Dependency Inversion Principle)
 */
@Controller
@RequestMapping("/cadastro")
public class CadastroController {

    @Autowired
    ICandidatoRepository candidatoRepository;

    @GetMapping
    public ModelAndView cadastroGet(@RequestParam Map<String, String> params, ModelMap model) {
        return new ModelAndView("cadastro");
    }

    @PostMapping
    public ModelAndView cadastroPost(@RequestParam Map<String, String> params, ModelMap model) {
        String nome = params.get("nome");
        String email = params.get("email");
        String telefone = params.get("telefone");
        String bairro = params.get("bairro");
        String curso = params.get("curso");
        String erro = "";
        String saida = "";


        if (nome.isEmpty() || email.isEmpty() || telefone.isEmpty() || bairro.isEmpty() || curso.isEmpty()) {
            erro = "Todos os campos são obrigatórios";
        } else {
            Candidato c = new Candidato();
            c.setNome(nome);
            c.setEmail(email);
            c.setTelefone(telefone);
            c.setBairro(bairro);
            c.setCursoInteresse(curso);
            c.setDataCadastro(LocalDateTime.now());

            candidatoRepository.save(c);
            model.addAttribute("candidato", c);
            saida = "Os Oráculos garantiram sua inscrição";

        }
        model.addAttribute("saida", saida);
        model.addAttribute("erro", erro);
        return new ModelAndView("cadastro");
    }
}
