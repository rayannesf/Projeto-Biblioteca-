package dao;

import dto.LivroDTO;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LivroDAO {

    public void cadastrarLivro(LivroDTO livro) throws ClassNotFoundException, SQLException {
        String sql = "INSERT INTO livros (titulo, autor, editora, genero, quantidade) "
                   + "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = new ConexaoDAO().conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setString(1, livro.getTitulo());
            pstm.setString(2, livro.getAutor());
            pstm.setString(3, livro.getEditora());
            pstm.setString(4, livro.getGenero());
            pstm.setInt(5, livro.getQuantidade());
            pstm.executeUpdate();
        }
    }

    public List<LivroDTO> pesquisarLivros(String pesquisa) throws ClassNotFoundException, SQLException {
        List<LivroDTO> lista = new ArrayList<LivroDTO>();
        String sql = "SELECT * FROM livros WHERE titulo LIKE ? OR autor LIKE ? ORDER BY titulo";

        try (Connection con = new ConexaoDAO().conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            String termo = "%" + (pesquisa == null ? "" : pesquisa.trim()) + "%";
            pstm.setString(1, termo);
            pstm.setString(2, termo);

            try (ResultSet rs = pstm.executeQuery()) {
                while (rs.next()) {
                    LivroDTO livro = new LivroDTO();
                    livro.setIdLivro(rs.getInt("id_livro"));
                    livro.setTitulo(rs.getString("titulo"));
                    livro.setAutor(rs.getString("autor"));
                    livro.setEditora(rs.getString("editora"));
                    livro.setGenero(rs.getString("genero"));
                    livro.setQuantidade(rs.getInt("quantidade"));
                    lista.add(livro);
                }
            }
        }
        return lista;
    }

    public LivroDTO buscarLivroPorId(int id) throws ClassNotFoundException, SQLException {
        String sql = "SELECT * FROM livros WHERE id_livro = ?";
        try (Connection con = new ConexaoDAO().conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setInt(1, id);
            try (ResultSet rs = pstm.executeQuery()) {
                if (rs.next()) {
                    LivroDTO livro = new LivroDTO();
                    livro.setIdLivro(rs.getInt("id_livro"));
                    livro.setTitulo(rs.getString("titulo"));
                    livro.setAutor(rs.getString("autor"));
                    livro.setEditora(rs.getString("editora"));
                    livro.setGenero(rs.getString("genero"));
                    livro.setQuantidade(rs.getInt("quantidade"));
                    return livro;
                }
            }
        }
        return null;
    }

  
public void alterarLivro(LivroDTO livro) throws ClassNotFoundException, SQLException {
    String sql = "UPDATE livros SET titulo=?, autor=?, editora=?, genero=?, "
               + "quantidade=? WHERE id_livro=?";

    try (Connection con = new ConexaoDAO().conexaoBD();
         PreparedStatement pstm = con.prepareStatement(sql)) {
        pstm.setString(1, livro.getTitulo());
        pstm.setString(2, livro.getAutor());
        pstm.setString(3, livro.getEditora());
        pstm.setString(4, livro.getGenero());
        pstm.setInt(5, livro.getQuantidade());
        pstm.setInt(6, livro.getIdLivro());
        pstm.executeUpdate();
    }
}


    public void deletarLivro(int id) throws ClassNotFoundException, SQLException {
        String sql = "DELETE FROM livros WHERE id_livro = ?";
        try (Connection con = new ConexaoDAO().conexaoBD();
             PreparedStatement pstm = con.prepareStatement(sql)) {
            pstm.setInt(1, id);
            pstm.executeUpdate();
        }
    }
}
