package br.edu.fateczl.oraculo;

import br.edu.fateczl.oraculo.repository.ITipoMensagemRepository;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest
class OraculoApplicationTests {
    @Autowired
    ITipoMensagemRepository tipoMensagem;


    @Test
    void contextLoads() {
    }

    @Test
    void mensagens() {

        tipoMensagem.findAll().forEach(System.out::println);
    }

}
