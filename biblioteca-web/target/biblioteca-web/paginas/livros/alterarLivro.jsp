<%@ page import="dao.LivroDAO" %>
<%@ page import="dto.LivroDTO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    try {
        LivroDTO livro = new LivroDTO();
        livro.setIdLivro(Integer.parseInt(request.getParameter("id")));
        livro.setTitulo(request.getParameter("titulo").trim());
        livro.setAutor(request.getParameter("autor").trim());
        livro.setEditora(request.getParameter("editora"));
        livro.setGenero(request.getParameter("genero"));
        livro.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));

        new LivroDAO().alterarLivro(livro);
        response.sendRedirect("listarLivros.jsp?mensagem=alterado");
    } catch (Exception e) {
        application.log("Erro ao alterar livro", e);
        response.sendRedirect("listarLivros.jsp?erro=alterar");
    }
%>
