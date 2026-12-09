<%@ page import="dao.LivroDAO" %>
<%@ page import="dto.LivroDTO" %>
<%@ page import="java.util.List" %>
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
    request.setCharacterEncoding("UTF-8");
    String pesquisa = request.getParameter("pesquisa");
    List<LivroDTO> livros = new LivroDAO().pesquisarLivros(pesquisa);
%>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Biblioteca - Livros</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <div class="topo">
        <div>
            <h1>Biblioteca </h1>
            <p>Gerenciamento de livros</p>
        </div>
        <a class="botao" href="cadastrarLivro.jsp">Cadastrar livro</a>
    </div>

    <% if ("cadastrado".equals(request.getParameter("mensagem"))) { %>
        <div class="mensagem">Livro cadastrado com sucesso.</div>
    <% } else if ("alterado".equals(request.getParameter("mensagem"))) { %>
        <div class="mensagem">Livro alterado com sucesso.</div>
    <% } else if ("excluido".equals(request.getParameter("mensagem"))) { %>
        <div class="mensagem">Livro excluído com sucesso.</div>
    <% } %>

    <form action="listarLivros.jsp" method="get">
        <label for="pesquisa">Pesquisar por título ou autor:</label>
        <input type="search" id="pesquisa" name="pesquisa"
               value="<%= escapar(pesquisa) %>" placeholder="Digite o título ou autor">
        <button type="submit">Pesquisar</button>
        <a class="botao" href="listarLivros.jsp">Limpar</a>
    </form>

    <h2>Livros cadastrados</h2>
    <p>Total encontrado: <%= livros.size() %></p>

    <table>
        <thead>
        <tr>
            <th>Código</th>
            <th>Título</th>
            <th>Autor</th>
            <th>Editora</th>
            <th>Gênero</th>
            <th>Quantidade</th>
            <th>Ações</th>
        </tr>
        </thead>
        <tbody>
        <% if (livros.isEmpty()) { %>
            <tr><td colspan="7">Nenhum livro encontrado.</td></tr>
        <% } else {
            for (LivroDTO livro : livros) { %>
                <tr>
                    <td><%= livro.getIdLivro() %></td>
                    <td><%= escapar(livro.getTitulo()) %></td>
                    <td><%= escapar(livro.getAutor()) %></td>
                    <td><%= escapar(livro.getEditora()) %></td>
                    <td><%= escapar(livro.getGenero()) %></td>
                    <td><%= livro.getQuantidade() %></td>
                    <td class="acoes">
                        <a href="formAlterarLivro.jsp?id=<%= livro.getIdLivro() %>">Editar</a>
                        <a href="formDeletarLivro.jsp?id=<%= livro.getIdLivro() %>">Excluir</a>
                    </td>
                </tr>
        <%  }
           } %>
        </tbody>
    </table>
</div>
</body>
</html>
