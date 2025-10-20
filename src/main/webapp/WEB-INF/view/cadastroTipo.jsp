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
    <title>Administração de Mensagens</title>
</head>
<body style="background: #EAEAE5" class="d-flex flex-column min-vh-100">
<jsp:include page="header.jsp"/>
<div class="container" align="center">
    <form action="cadastroTipo" method="post" class="w-50">
        <%--Botao Listagem--%>
        <input type="submit" value="Listar Mensagens" name="botaoListar" id="botaoListar" class="btn botao-rosa w-100 mb-3 mt-5 fw-semibold">

        <%--Dropdown Tipo--%>
        <div class="input-group input-group-lg mb-3">
            <label class="input-group-text rosa-backgroud" for="tipo">Tipo da Mensagem</label>
            <select class="form-select" id="tipo" name="tipo">
                <option selected disabled>Escolha o tipo da mensagem...</option>
                <option value="trabalho">Trabalho</option>
                <option value="estudo">Estudo</option>
                <option value="vida pessoal">Vida Pessoal</option>
            </select>
        </div>

        <%--Frase--%>
        <div class="input-group input-group-lg mb-3">
            <span class="input-group-text rosa-backgroud" id="addon1">Frase</span>
            <input type="text" class="form-control" placeholder="Digite a frase aqui"
                   id="frase" name="frase">
        </div>

        <%--Autor--%>
        <div class="input-group input-group-lg mb-3">
            <span class="input-group-text rosa-backgroud" id="addon2">Autor</span>
            <input type="text" class="form-control" placeholder="Digite o autor da frase aqui"
                   id="autor" name="autor">
        </div>

        <%--Obra--%>
        <div class="input-group input-group-lg mb-3">
            <span class="input-group-text rosa-backgroud" id="addon3">Obra</span>
            <input type="text" class="form-control" placeholder="Digite a obra da frase aqui"
                   id="obra" name="obra">
        </div>

        <%--Botoes--%>
        <div class="row">
            <div class="col">
                <input type="submit" id="botaoInserir" name="botaoInserir"
                       value="Cadastrar Mensagem" class="btn botao-rosa w-100 fw-semibold">
                <%--style="--bs-btn-bg: #713c7c; --bs-btn-hover-bg: #8d6396"--%>
            </div>
            <div class="col">
                <input type="submit" id="botaoAtualizar" name="botaoAtualizar"
                       value="Atualizar Mensagem" class="btn botao-rosa w-100 fw-semibold">
            </div>
        </div>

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

    <%--Tabela de listagem--%>
    <div class="container d-flex align-items-center justify-content-center">
        <c:if test="${not empty mensagens}">
            <div class="card mx-3 my-3">
                <div class="card-body">
                    <table class="table table-striped table-hover">
                        <thead>
                        <tr>
                            <th>ID</th>
                            <th>Frase</th>
                            <th>Autor</th>
                            <th>Obra</th>
                            <th>Tipo</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="m" items="${mensagens}">
                            <tr>
                                <td>${m.id}</td>
                                <td>${m.frase}</td>
                                <td>${m.autor}</td>
                                <td>${m.obra}</td>
                                <td>${m.tipo}</td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </div>
        </c:if>
    </div>
</div>
</body>
<jsp:include page="footer.jsp"/>
</html>
