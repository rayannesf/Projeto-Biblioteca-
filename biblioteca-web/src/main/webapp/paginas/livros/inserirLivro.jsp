<%@ page import="dao.LivroDAO" %>
<%@ page import="dto.LivroDTO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    request.setCharacterEncoding("UTF-8");
    try {
        LivroDTO livro = new LivroDTO();
        livro.setTitulo(request.getParameter("titulo").trim());
        livro.setAutor(request.getParameter("autor").trim());
        livro.setEditora(request.getParameter("editora"));
        livro.setGenero(request.getParameter("genero"));
        livro.setQuantidade(Integer.parseInt(request.getParameter("quantidade")));

        new LivroDAO().cadastrarLivro(livro);
        response.sendRedirect("listarLivros.jsp?mensagem=cadastrado");
    } catch (Exception e) {
        application.log("Erro ao cadastrar livro", e);
        response.sendRedirect("cadastrarLivro.jsp?erro=1");
    }
%>
