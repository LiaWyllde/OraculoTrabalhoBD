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
    <title>Consulta de Candidatos</title>
</head>
<jsp:include page="header.jsp"/>
<body style="background: #EAEAE5" class="d-flex flex-column min-vh-100">
<div class="container" align="center">
    <form action="consultaCandidatos" method="post" class="w-75 mt-5">

        <%--Dropdown do curso para consultar--%>
        <div class="input-group input-group-lg mb-3">
            <label class="input-group-text rosa-backgroud" for="curso">Curso</label>
            <select class="form-select" id="curso" name="curso">
                <option selected disabled>Escolha o curso para listar por curso</option>
                <option value="Análise e Desenvolvimento de Sistemas">Análise e Desenvolvimento de Sistemas</option>
                <option value="Comércio Exterior">Comércio Exterior</option>
                <option value="produtos plasticos">Desenvolvimento de Produtos Plásticos</option>
                <option value="Desenvolvimento de Produtos Plásticos">Desenvolvimento de Software Multiplataforma</option>
                <option value="Gestão de Recursos Humanos">Gestão de Recursos Humanos</option>
                <option value="Gestão Empresarial">Gestão Empresarial</option>
                <option value="Logística">Logística</option>
                <option value="Polímeros">Polímeros</option>
            </select>
            <input type="submit" value="Buscar por Curso Selecionado" name="botaoBuscarCurso" id="botaoBuscarCurso" class="btn botao-rosa">
        </div>

        <%--Buscar por bairro--%>
        <div class="input-group input-group-lg mb-3">
            <label class="input-group-text rosa-backgroud" for="bairro">Bairro</label>
            <input type="text" class="form-control" placeholder="Digite o bairro"
                   id="bairro" name="bairro">
            <input type="submit" value="Buscar por Bairro" name="botaoBuscarBairro" id="botaoBuscarBairro" class="btn botao-rosa">
        </div>

        <%--Botoes de listagem--%>
        <div class="d-flex justify-content-between mt-4 gap-3">
            <input type="submit" value="Listar todos ordernados por curso" name="botaoListarCurso" id="botaoListarCurso"
                   class="btn btn-lg botao-rosa w-50">
            <input type="submit" value="Listar todos ordernados por bairro" name="botaoListarBairro" id="botaoListarBairro"
                   class="btn btn-lg botao-rosa w-50">
        </div>
        <div class="d-flex justify-content-between mt-4 gap-3">
            <input type="submit" value="Listar 10 primeiros" name="botaoListarPrimeiros" id="botaoListarPrimeiros"
                   class="btn btn-lg botao-rosa w-50">
            <input type="submit" value="Listar 10 últimos" name="botaoListarUltimos" id="botaoListarUltimos"
                   class="btn btn-lg botao-rosa w-50">
        </div>

    </form>

    <%--Tabela de listagem--%>
    <div class="container d-flex align-items-center justify-content-center">
        <c:if test="${not empty candidatos}">
            <div class="card mx-3 my-3" style="width: 100%;">
                <div class="card-body">
                    <table class="table table-striped table-hover">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nome</th>
                            <th>E-Mail</th>
                            <th>Telefone</th>
                            <th>Bairro</th>
                            <th>Curso de Interesse</th>
                            <th>Data de Cadastro</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="c" items="${candidatos}">
                            <tr>
                                <td>${c.id}</td>
                                <td>${c.nome}</td>
                                <td>${c.email}</td>
                                <td>${c.telefone}</td>
                                <td>${c.bairro}</td>
                                <td>${c.cursoInteresse}</td>
                                <td>${c.dataCadastroFormatada}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>
    </div>

</div>
<jsp:include page="footer.jsp"/>
</body>
</html>
