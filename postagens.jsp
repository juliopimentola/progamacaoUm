
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="model.Postagem" %>

<jsp:include page="header.jsp" />

<div class="container publicacoes">

    <h1>Notícias e artigos</h1>

    <p class="descricao">
        Confira as novidades, notícias e publicações da nossa comunidade.
    </p>

    <%
        List<Postagem> postagens =
            (List<Postagem>) request.getAttribute("postagens");

        SimpleDateFormat formato =
            new SimpleDateFormat("dd/MM/yyyy HH:mm");
    %>

    <% if (postagens == null || postagens.isEmpty()) { %>

        <div class="alert alert-info">
            Ainda não existem publicações.
        </div>

    <% } else { %>

        <% for (Postagem postagem : postagens) { %>

            <article class="postagem border rounded p-3 mb-4">

                <h2><%= postagem.getTitulo() %></h2>

                <% if (postagem.getImagem() != null &&
                       !postagem.getImagem().isEmpty()) { %>

                    <img
                        class="img-fluid mb-3 imagem-postagem"
                        src="<%= postagem.getImagem() %>"
                        alt="Imagem da postagem"
                    >

                <% } %>

                <p class="conteudo-postagem">
                    <%= postagem.getConteudo() %>
                </p>

                <small class="informacoes-postagem">
                    Publicado por
                    <strong><%= postagem.getAutorNome() %></strong>

                    em

                    <%= postagem.getDataPublicacao() != null
                        ? formato.format(postagem.getDataPublicacao())
                        : "Data não informada" %>
                </small>

            </article>

        <% } %>

    <% } %>

</div>

<jsp:include page="footer.jsp" />
