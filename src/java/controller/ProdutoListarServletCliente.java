package controller;

import model.Produto;
import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/produto/listar_1")
public class ProdutoListarServletCliente extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Produto> lista = new ArrayList<>();

        try (Connection con = Conexao.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM produto ORDER BY id_produto DESC")) {

            while (rs.next()) {
                Produto p = new Produto();
                p.setIdProduto(rs.getInt("id_produto"));
                p.setNome(rs.getString("nome"));
                p.setCategoria(rs.getString("categoria"));
                p.setDescricao(rs.getString("descricao"));
                p.setPreco(rs.getDouble("preco"));
                p.setEstoque(rs.getInt("estoque"));
                p.setImagem(rs.getString("imagem"));
                try { p.setArquivoPdf(rs.getString("arquivo_pdf")); } catch (Exception ex) { p.setArquivoPdf(null); }
                // novos campos para livros
                try { p.setAutor(rs.getString("autor")); } catch (Exception ex) { p.setAutor(null); }
                try { p.setQuantidade(rs.getInt("quantidade")); } catch (Exception ex) { p.setQuantidade(p.getEstoque()); }
                lista.add(p);
            }

            req.setAttribute("produtos", lista);
            req.getRequestDispatcher("/produtos_cliente.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao listar produtos: " + e.getMessage());
        }
    }
}
