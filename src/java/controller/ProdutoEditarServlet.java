package controller;

import model.Produto;
import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/produto/editar")
public class ProdutoEditarServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));

        try (Connection con = Conexao.getConnection()) {

            String sql = "SELECT * FROM produto WHERE id_produto = ?";
            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setInt(1, id);

            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                Produto p = new Produto();
                p.setIdProduto(rs.getInt("id_produto"));
                p.setNome(rs.getString("nome"));
                p.setCategoria(rs.getString("categoria"));
                p.setDescricao(rs.getString("descricao"));
                p.setPreco(rs.getDouble("preco"));
                p.setEstoque(rs.getInt("estoque"));
                p.setImagem(rs.getString("imagem"));
                // novos campos
                try { p.setAutor(rs.getString("autor")); } catch (Exception ex) { p.setAutor(null); }
                try { p.setQuantidade(rs.getInt("quantidade")); } catch (Exception ex) { p.setQuantidade(p.getEstoque()); }

                req.setAttribute("produto", p);
                req.getRequestDispatcher("/produto_editar.jsp").forward(req, resp);
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao carregar produto");
        }
    }
}
