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
    <title>Área do Administrador</title>
</head>
<jsp:include page="header.jsp"></jsp:include>
<body style="background: #EAEAE5" class="d-flex flex-column min-vh-100">
<div class="container">
    <div class="d-flex align-items-center column-gap-5">
        <div class="col-md-5" align="center" style="margin: auto; padding-top: 250px">
            <a href="cadastroTipo" class="btn btn-lg botao-rosa fs-1 w-100">Gerir Mensagens</a>
        </div>
        <div class="col-md-5" align="center" style="margin: auto; padding-top: 250px">
            <a href="consultaCandidatos" class="btn btn-lg botao-rosa fs-1 w-100">Consultar Cadastros</a>
        </div>
    </div>
</div>
<jsp:include page="footer.jsp"/>
</body>
</html>
