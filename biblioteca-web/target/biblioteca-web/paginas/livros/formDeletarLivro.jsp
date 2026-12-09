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
        application.log("Erro ao buscar livro para exclusão", e);
    }
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Excluir livro</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <% if (livro == null) { %>
        <h1>Livro não encontrado</h1>
        <a class="botao" href="listarLivros.jsp">Voltar</a>
    <% } else { %>
        <h1>Excluir livro</h1>
        <p>Tem certeza de que deseja excluir este livro?</p>
        <p><strong>Título:</strong> <%= escapar(livro.getTitulo()) %></p>
        <p><strong>Autor:</strong> <%= escapar(livro.getAutor()) %></p>
        <form action="deletarLivro.jsp" method="post">
            <input type="hidden" name="id" value="<%= livro.getIdLivro() %>">
            <button type="submit">Confirmar exclusão</button>
            <a class="botao" href="listarLivros.jsp">Cancelar</a>
        </form>
    <% } %>
</div>
</body>
</html>
