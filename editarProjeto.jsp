<%@page contentType="text/html" pageEncoding="UTF-8"%>
<jsp:include page = "header.jsp" />
<div class="container">
    <h1>Edição de Projetos</h1>
    <form action="editarProjeto" method="post">
         <input type="hidden" id="id" name="id" value="<%= request.getAttribute("id") %>">
        <div class="mb-3">
            <label  class="form-label">Uma Dose de Prazer</label>
            <input type="text" class="form-control" id="titulo" name="titulo" value="<% out.print(request.getAttribute("titulo")); %>">
        </div>
        
        <div class="mb-3">
            <label class="form-label">Uma Dose de Prazer é uma cafeteria moderna, charmosa e cheia de personalidade, criada para transformar cada pausa em uma experiência irresistível. Com um nome provocante e divertido, a cafeteria combina o prazer de um bom café com sabores marcantes e momentos inesquecíveis.

O cardápio oferece cafés expressos, cappuccinos cremosos, frappés, chocolates quentes, bebidas especiais, bolos artesanais, brownies, tortas, croissants e sobremesas deliciosas. Cada produto é preparado com ingredientes selecionados, muito cuidado e uma pitada especial de criatividade.

O ambiente possui uma decoração sofisticada e acolhedora, com tons de preto, vinho, marrom e dourado, iluminação intimista e detalhes elegantes. A proposta é transmitir sensualidade, bom humor e exclusividade sem perder o aconchego.

O grande diferencial da marca é sua comunicação descontraída, com frases de duplo sentido, nomes criativos para os produtos e uma identidade visual marcante.</label>
            <textarea class="form-control" id="descricao" name="descricao" rows="3" ><% out.print(request.getAttribute("descricao")); %></textarea>
        </div>
        
        <div class="mb-3">
            <label  class="form-label">Link</label>
            <input class="form-control" id="link" name="link" rows="3" value="<% out.print(request.getAttribute("link")); %>">
        </div>
        
         <div class="mb-3">
            <label  class="form-label">Tecnologias</label>
            <input class="form-control" id="tecnologias" name="tecnologias" rows="3" value="<% out.print(request.getAttribute("tecnologias")); %>">
        </div>
        
         <div class="mb-3">
            <label for="exampleInputPassword1" class="form-label">Data</label>
            <input class="form-control" id="data" name="data" rows="3" value="<% out.print(request.getAttribute("data_criacao")); %>">
         </div>
        <button type="submit" class="btn btn-primary">Cadastro</button>

    </form>
</div>
<jsp:include page = "footer.jsp" />