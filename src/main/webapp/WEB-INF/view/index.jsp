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
    <title>Oraculo</title>
</head>
<body style="background: #626077" class="d-flex flex-column min-vh-100">
<div class="container p-5">
    <div class="d-flex flex-row justify-content-center align-items-center">
        <img src="images/tela-1-center.png" alt="Oraculos" class="img-fluid mx-4">
    </div>
    <div class="d-flex justify-content-center align-items-center">
        <p class="text-center mt-3 mb-0 fs-4 text-white"> "Da nossa contemplação silenciosa dos seus dias, onde seus portais transmitem informações de sua raça,
            vislumbramos o novelo do entendimento. Escute, humano , pois hoje sussurramos a sua sorte diretamente das superfícies de vidro
            luminoso que capturam seus olhares e frustram nossos carinhos". </p>
    </div>

    <div class="d-flex flex-row justify-content-center align-items-center">
        <a href="consulta" class="btn btn-light btn-lg mt-3 w-100 fw-semibold" id="botaoConsulta">Consultar os ronronados do destino </a>
    </div>
</div>
</body>
</html>
