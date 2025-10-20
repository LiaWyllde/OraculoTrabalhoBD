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
    <title>Login - Admin</title>
</head>
<body style="background: #EAEAE5" class="d-flex flex-column min-vh-100">
<jsp:include page="header.jsp"/>
<div class="container" align="center">
    <h1 class="mt-3 mb-5">Acesso Restrito</h1>
    <form action="login" method="post" class="w-50">

        <%--Usuario input--%>
        <div class="input-group mb-2">
            <span class="input-group-text rosa-backgroud" id="addon1">Usuário</span>
            <input type="text" class="form-control" id="usuario" name="usuario" placeholder="Usuario de administração">
        </div>

        <%--Senha Input--%>
        <div class="input-group mb-5">
            <span class="input-group-text rosa-backgroud" id="addon2">Senha</span>
            <input type="password" id="senha" name="senha" class="form-control" placeholder="Senha">
            <button class="btn botao-rosa" type="button" onclick="toggleSenha('senha', this)">
                <i class="bi bi-eye"></i>
            </button>
        </div>

        <input type="submit" name="botaoLogin" id="botaoLogin" class="btn botao-rosa w-50 fw-semibold" value="Entrar">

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


    <script>
        function toggleSenha(id, btn) {
            const input = document.getElementById(id);
            const icon = btn.querySelector("i");

            if (input.type === "password") {
                input.type = "text";
                icon.classList.remove("bi-eye");
                icon.classList.add("bi-eye-slash");
            } else {
                input.type = "password";
                icon.classList.remove("bi-eye-slash");
                icon.classList.add("bi-eye");
            }
        }
    </script>
</div>
<jsp:include page="footer.jsp"/>
</body>
</html>


