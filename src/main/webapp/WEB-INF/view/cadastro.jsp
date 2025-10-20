<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet"
          integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
            integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/style.css">
    <title>Cadastro de Candidato</title>
</head>
<body style="background: #626077" class="d-flex flex-column min-vh-100">
<div class="container p-5">
    <p class="text-center mt-3 mb-5 fs-4 text-white">Pela sabedoria felina e também para alegria dos que te cercam — já que apenas gatos
        devem comer o dormir o dia
        todo —, o conselho decidiu que você deveria fazer uma faculdade! Venha fazer Análise de Desenvolvimento de Sistemas e outros cursos
        na Fatec Zona Leste.</p>

    <div class="row align-items-center justify-content-center">
        <div class="col-md-5 text-center">
            <img src="${pageContext.request.contextPath}/images/tela-4-left.png" class="img-fluid" alt="Oraculos">
        </div>

        <div class="col-md-7">
            <form action="cadastro" method="post" class="w-100 mt-3">
                <%--Nome Input--%>
                <div class="input-group input-group-lg mb-3">
                    <span class="input-group-text" id="addon1">Nome</span>
                    <input type="text" class="form-control" placeholder="Seu nome aqui"
                           id="nome" name="nome">
                </div>

                <%--Email Input--%>
                <div class="input-group input-group-lg mb-3">
                    <span class="input-group-text" id="addon2">Email</span>
                    <input type="text" class="form-control" placeholder="Seu email aqui"
                           id="email" name="email">
                </div>

                <%--Telefone Input--%>
                <div class="input-group input-group-lg mb-3">
                    <span class="input-group-text" id="addon3">Telefone</span>
                    <input type="text" class="form-control" placeholder="Seu telefone aqui"
                           id="telefone" name="telefone">
                </div>

                <%--Bairro Input--%>
                <div class="input-group input-group-lg mb-3">
                    <span class="input-group-text" id="addon4">Bairro</span>
                    <input type="text" class="form-control" placeholder="Seu bairro de residência aqui"
                           id="bairro" name="bairro">
                </div>

                <%--Dropdown dos cursos disponiveis--%>
                <div class="input-group input-group-lg mb-3">
                    <label class="input-group-text" for="curso">Curso</label>
                    <select class="form-select" id="curso" name="curso">
                        <%--O valor do atributo value da <option> selecionada será enviado
                        para a controller no parâmetro curso. (Dropdown Technologies)--%>
                        <option selected disabled>Escolha seu curso de interesse...</option>
                        <option value="Análise e Desenvolvimento de Sistemas">Análise e Desenvolvimento de Sistemas</option>
                        <option value="Comércio Exterior">Comércio Exterior</option>
                        <option value="produtos plasticos">Desenvolvimento de Produtos Plásticos</option>
                        <option value="Desenvolvimento de Produtos Plásticos">Desenvolvimento de Software Multiplataforma</option>
                        <option value="Gestão de Recursos Humanos">Gestão de Recursos Humanos</option>
                        <option value="Gestão Empresarial">Gestão Empresarial</option>
                        <option value="Logística">Logística</option>
                        <option value="Polímeros">Polímeros</option>
                    </select>
                </div>

                <input type="submit" name="botao" id="botao"
                       value="Enviar cadastro para o Oráculo" class="btn btn-lg btn-light w-100 fw-semibold mb-3">


                <%--Erros e saídas--%>
                <div class="container my-3" align="center">
                    <c:if test="${not empty saida }">
                        <h4 style="color: #63d269;"><c:out value="${saida }"/></h4>
                    </c:if>
                </div>

                <div class="container my-3" align="center">
                    <c:if test="${not empty erro }">
                        <h4 style="color: #fc3c3c;"><c:out value="${erro }"/></h4>
                    </c:if>
                </div>
            </form>
        </div>
    </div>

    <p class="text-center mt-5 fs-4 text-white"><strong>Ao se cadastrar você concorda em receber informações sobre o vestibular por email e
        SMS</strong></p>
</div>

</body>
</html>
