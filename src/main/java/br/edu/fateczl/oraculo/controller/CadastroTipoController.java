package br.edu.fateczl.oraculo.controller;

import br.edu.fateczl.oraculo.model.MensagemEstudo;
import br.edu.fateczl.oraculo.model.MensagemTrabalho;
import br.edu.fateczl.oraculo.model.MensagemVidaPessoal;
import br.edu.fateczl.oraculo.model.TipoMensagem;
import br.edu.fateczl.oraculo.repository.ITipoMensagemRepository;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.InvalidDataAccessResourceUsageException;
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
 * LSP (Liskov Substitution Principle)
 * DIP (Dependency Inversion Principle)
 */
@Controller
@RequestMapping("/admin/cadastroTipo")
public class CadastroTipoController {

    @Autowired
    ITipoMensagemRepository repository;

    @GetMapping
    public ModelAndView cadastroGet(HttpSession session) {
        if (session.getAttribute("usuario") == null) {
            return new ModelAndView("redirect:/admin/login");
        }
        return new ModelAndView("cadastroTipo");
    }

    @PostMapping
    public ModelAndView cadastroPost(@RequestParam Map<String, String> params, ModelMap model) {
        String saida = "";
        String erro = "";
        List<TipoMensagem> mensagens = new ArrayList<>();

        TipoMensagem mensagem = new TipoMensagem();

        String botaoListar = "";
        String botaoInserir = "";
        String botaoAtualizar = "";

        try {
            String frase = params.get("frase");
            String autor = params.get("autor");
            String obra = params.get("obra");
            String tipo = params.get("tipo");


            botaoAtualizar = params.get("botaoAtualizar");
            botaoInserir = params.get("botaoInserir");
            botaoListar = params.get("botaoListar");

            if (botaoListar == null) {
                if (tipo == null) {
                    erro = "Tipo de mensagem inválido, selecione um tipo válido";
                    model.addAttribute("erro", erro);
                    return new ModelAndView("cadastroTipo");
                } else if (tipo.equalsIgnoreCase("trabalho")) {
                    MensagemTrabalho trabalho = new MensagemTrabalho();
                    trabalho.setFrase(frase);
                    trabalho.setAutor(autor);
                    trabalho.setObra(obra);

                    mensagem = trabalho;

                } else if (tipo.equalsIgnoreCase("estudo")) {
                    MensagemEstudo estudo = new MensagemEstudo();

                    estudo.setFrase(frase);
                    estudo.setAutor(autor);
                    estudo.setObra(obra);

                    mensagem = estudo;

                } else if (tipo.equalsIgnoreCase("vida pessoal")) {
                    MensagemVidaPessoal vidaPessoal = new MensagemVidaPessoal();

                    vidaPessoal.setFrase(frase);
                    vidaPessoal.setAutor(autor);
                    vidaPessoal.setObra(obra);

                    mensagem = vidaPessoal;
                }

            }

            if (botaoAtualizar != null) {
                TipoMensagem banco = repository.findByFrase(frase);
                mensagem.setId(banco.getId());
                repository.save(mensagem);
            }

            if (botaoListar != null) {
                mensagens = repository.findAllByOrderByTipo();
            }

            if (botaoInserir != null) {
                repository.save(mensagem);
                saida = "Mensagem cadastrada com sucesso";
            }

        } catch (InvalidDataAccessResourceUsageException e) {
            erro = "Não são permitidas modificações e exclusões";
        } finally {
            if (botaoListar == null) {
                mensagens = null;
            }

            model.addAttribute("saida", saida);
            model.addAttribute("erro", erro);
            model.addAttribute("mensagem", mensagem);
            model.addAttribute("mensagens", mensagens);
        }

        return new ModelAndView("cadastroTipo");
    }
}
