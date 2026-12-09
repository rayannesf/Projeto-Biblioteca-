<%@ page import="dao.LivroDAO" %>
<%@ page import="dto.LivroDTO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%!
    public String escapar(String valor) {
        if (valor == null) return "";
        return valor.replace("&", "&amp;").replace("<", "&lt;")
                    .replace(">", "&gt;").replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<%
    LivroDTO livro = null;
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        livro = new LivroDAO().buscarLivroPorId(id);
    } catch (Exception e) {
        application.log("Erro ao buscar livro para edição", e);
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Alterar livro</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <% if (livro == null) { %>
        <h1>Livro não encontrado</h1>
        <a class="botao" href="listarLivros.jsp">Voltar</a>
    <% } else { %>
        <h1>Alterar livro</h1>
        <form action="alterarLivro.jsp" method="post">
            <input type="hidden" name="id" value="<%= livro.getIdLivro() %>">
            <div class="campo">
                <label for="titulo">Título:</label>
                <input type="text" id="titulo" name="titulo" required maxlength="150" value="<%= escapar(livro.getTitulo()) %>">
            </div>
            <div class="campo">
                <label for="autor">Autor:</label>
                <input type="text" id="autor" name="autor" required maxlength="120" value="<%= escapar(livro.getAutor()) %>">
            </div>
            <div class="campo">
                <label for="editora">Editora:</label>
                <input type="text" id="editora" name="editora" maxlength="100" value="<%= escapar(livro.getEditora()) %>">
            </div>
            <div class="campo">
                <label for="genero">Gênero:</label>
                <input type="text" id="genero" name="genero" maxlength="80" value="<%= escapar(livro.getGenero()) %>">
            </div>
            <div class="campo">
                <label for="quantidade">Quantidade:</label>
                <input type="number" id="quantidade" name="quantidade" min="0" required value="<%= livro.getQuantidade() %>">
            </div>
            <button type="submit">Salvar alterações</button>
            <a class="botao" href="listarLivros.jsp">Cancelar</a>
        </form>
    <% } %>
</div>
</body>
</html>
