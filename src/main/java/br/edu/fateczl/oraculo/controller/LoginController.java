package br.edu.fateczl.oraculo.controller;

import br.edu.fateczl.oraculo.repository.IAdminRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import java.util.Map;

/*
 * Aplicacao do SOLID
 * SRP (Single Responsibility Principle)
 * DIP (Dependency Inversion Principle)
 */

@Controller
@RequestMapping("/admin/login")
public class LoginController {

    @Autowired
    IAdminRepository repository;

    @GetMapping
    public ModelAndView loginGet() {
        return new ModelAndView("login");
    }

    @RequestMapping
    public ModelAndView loginPost(@RequestParam Map<String, String> params, ModelMap model, HttpSession session) {
        String usuario = params.get("usuario");
        String senha = params.get("senha");

        String saida = repository.spLogin(usuario, senha);

        if (saida.contains("aprovado")) {
            session.setAttribute("usuario", usuario);
            return new ModelAndView("gerenciamento");
        } else {
            model.addAttribute("erro", saida);
            return new ModelAndView("login");
        }

    }
}
