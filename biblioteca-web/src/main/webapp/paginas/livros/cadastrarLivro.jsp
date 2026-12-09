<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <title>Cadastrar livro</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
<div class="container">
    <h1>Cadastrar livro</h1>

    <form action="inserirLivro.jsp" method="post">
        <div class="campo">
            <label for="titulo">Título:</label>
            <input type="text" id="titulo" name="titulo" required maxlength="150">
        </div>
        <div class="campo">
            <label for="autor">Autor:</label>
            <input type="text" id="autor" name="autor" required maxlength="120">
        </div>
        <div class="campo">
            <label for="editora">Editora:</label>
            <input type="text" id="editora" name="editora" maxlength="100">
        </div>
        <div class="campo">
            <label for="genero">Gênero:</label>
            <input type="text" id="genero" name="genero" maxlength="80">
        </div>
        <div class="campo">
            <label for="quantidade">Quantidade de exemplares:</label>
            <input type="number" id="quantidade" name="quantidade" min="0" required>
        </div>
        <button type="submit">Cadastrar</button>
        <a class="botao" href="listarLivros.jsp">Cancelar</a>
    </form>
</div>
</body>
</html>
