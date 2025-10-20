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
    <title>Oraculo - Consulta</title>
</head>
<body style="background: #AF809B" class="d-flex flex-column min-vh-100">
<div class="container p-5">
    <div class="d-flex flex-column justify-content-center align-items-stretch">
        <form action="consulta" method="post" class="d-flex flex-row justify-content-center align-items-center">
            <%--Card Oráculo 1--%>
            <div class="card mx-3 my-3" style="height: 720px; width: 566px">
                <div class="card-body d-flex flex-column text-center">
                    <img src="${pageContext.request.contextPath}/images/tela-2-especialista-estudos-left.png" alt="Oraculo Estudos"
                         class="img-fluid">
                    <p class="mb-0 fs-5 flex-grow-1 d-flex align-items-center justify-content-center">Sua dona conseguia trabalhar, estudar
                        e manter one piece em dia. É o cara do assunto.</p>
                    <button type="submit" name="botao" value="Estudo"
                            class="btn btn-lg botao-oraculo mt-auto mb-3 w-100 text-white fw-semibold">
                        Sorte nos estudos
                    </button>
                </div>
            </div>

            <%--Card Oráculo 2--%>
            <div class="card mx-3 my-3" style="height: 720px; width: 566px">
                <div class="card-body d-flex flex-column text-center">
                    <img src="${pageContext.request.contextPath}/images/tela-2-especialista-vida-pessoal-center.png"
                         alt="Oraculo Vida Pessoal"
                         class="img-fluid">
                    <p class="mb-0 fs-5 flex-grow-1 d-flex align-items-center justify-content-center">Não há um shoujo que tenha passado
                        longe dos portais de sua dona. Entende tudo da vida humana. </p>
                    <button type="submit" name="botao" value="Vida Pessoal"
                            class="btn btn-lg botao-oraculo mt-auto mb-3 w-100 text-white fw-semibold">
                        Sorte na vida pessoal
                    </button>
                </div>
            </div>

            <%--Card Oráculo 3--%>
            <div class="card mx-3 my-3" style="height: 720px; width: 566px">
                <div class="card-body d-flex flex-column text-center">
                    <img src="${pageContext.request.contextPath}/images/tela-2-especialista-trabalho-right.png" alt="Oraculo Trabalho"
                         class="img-fluid">
                    <p class="mb-0 fs-5 flex-grow-1 d-flex align-items-center justify-content-center">Seu dono assistiu inúmeras obras sobre
                        trabalho duro. Transcendeu um especialista nato.</p>
                    <button type="submit" name="botao" value="Trabalho"
                            class="btn btn-lg botao-oraculo mt-auto mb-3 w-100 text-white fw-semibold">
                        Sorte no trabalho
                    </button>
                </div>
            </div>

        </form>

        <c:if test="${not empty mensagem}">
        <!-- Modal da mensagem -->
        <div class="modal fade" id="staticBackdrop" data-bs-backdrop="static" data-bs-keyboard="false" tabindex="-1"
             aria-labelledby="staticBackdropLabel" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered modal-xl">
                <div class="modal-content" style="min-height: 700px">
                    <div class="modal-header">
                        <p class="text-start fs-5 mb-0">Miau! Meus ouvidos, sempre atentos aos portais, captaram uma verdade para
                            você </p>
                    </div>
                    <div class="modal-body mt-5">
                        <div class="row align-items-center">
                            <div class="col-5">
                                <c:if test="${mensagem.tipo == 'Estudo'}">
                                    <img src="${pageContext.request.contextPath}/images/tela-2-especialista-estudos-left.png"
                                         alt="Oraculo Estudos" class="img-fluid">
                                </c:if>
                                <c:if test="${mensagem.tipo == 'Trabalho'}">
                                    <img src="${pageContext.request.contextPath}/images/tela-2-especialista-trabalho-right.png"
                                         alt="Oraculo Trabalho" class="img-fluid">
                                </c:if>
                                <c:if test="${mensagem.tipo == 'VidaPessoal'}">
                                    <img src="${pageContext.request.contextPath}/images/tela-2-especialista-vida-pessoal-center.png"
                                         alt="Oraculo Vida Pessoal" class="img-fluid">
                                </c:if>
                            </div>
                            <div class="col-7">
                                <p class="text-center mx-3 mb-0 fs-5">Uma vez, em uma obra chamada <strong>${mensagem.obra}</strong> captei a
                                    mensagem
                                    proferida por um humano de nome <strong>${mensagem.autor}</strong>. Apesar da pouca sabedoria humana, o
                                    que
                                    foi dito serve para sua reflexão</p>
                                <p class="text-center mb-0 mt-5 fs-5">${mensagem.frase}</p>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer justify-content-between">
                        <span class="text-start fs-5">
                            Redirecionando para a página de cadastro em <strong id="countdown">30</strong> segundos
                        </span>
                        <a href="cadastro" class="btn btn-lg botao-oraculo">Fechar</a>
                    </div>
                </div>
            </div>

            <!-- Script para abrir o modal automaticamente -->
            <script>
                document.addEventListener("DOMContentLoaded", function () {
                    const modal = new bootstrap.Modal(document.getElementById('staticBackdrop'));
                    modal.show();


                    const redirectUrl = 'cadastro';
                    const delay = 30;

                    setTimeout(function () {
                        window.location.href = redirectUrl;
                    }, delay * 1000);

                    let segundos = delay;
                    const countdown = document.getElementById('countdown');
                    const countdownIntervalo = setInterval(function () {
                        segundos--;
                        countdown.textContent = segundos.toString();
                        if (segundos <= 0) {
                            clearInterval(countdownIntervalo);
                        }
                    }, 1000);
                });
            </script>
            </c:if>
        </div>

    </div>
</body>
</html>