<%@ page import="dao.LivroDAO" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    try {
        int id = Integer.parseInt(request.getParameter("id"));
        new LivroDAO().deletarLivro(id);
        response.sendRedirect("listarLivros.jsp?mensagem=excluido");
    } catch (Exception e) {
        application.log("Erro ao excluir livro", e);
        response.sendRedirect("listarLivros.jsp?erro=excluir");
    }
%>
