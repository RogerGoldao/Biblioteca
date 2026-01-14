package controller;

import model.ItemPedido;
import model.Produto;
import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/pedido_detalhes_admin")
public class PedidoDetalhesAdminServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int idPedido = Integer.parseInt(req.getParameter("id"));

        List<ItemPedido> itens = new ArrayList<>();

        try (Connection con = Conexao.getConnection()) {
            String sql = "SELECT i.id_item, i.id_produto, i.quantidade, i.preco_unit, i.subtotal, " +
                         "p.nome, p.categoria, p.imagem " +
                         "FROM item_pedido i " +
                         "JOIN produto p ON i.id_produto = p.id_produto " +
                         "WHERE i.id_pedido=?";
            try (PreparedStatement stmt = con.prepareStatement(sql)) {
                stmt.setInt(1, idPedido);
                ResultSet rs = stmt.executeQuery();

                while (rs.next()) {
                    Produto p = new Produto();
                    p.setIdProduto(rs.getInt("id_produto"));
                    p.setNome(rs.getString("nome"));
                    p.setCategoria(rs.getString("categoria"));
                    p.setImagem(rs.getString("imagem"));

                    ItemPedido item = new ItemPedido();
                    item.setIdItem(rs.getInt("id_item"));
                    item.setProduto(p);
                    item.setQuantidade(rs.getInt("quantidade"));
                    item.setPrecoUnit(rs.getDouble("preco_unit"));
                    item.setSubtotal(rs.getDouble("subtotal"));

                    itens.add(item);
                }
            }

            req.setAttribute("itens", itens);
            req.getRequestDispatcher("/admin/pedido_detalhes_admin.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao buscar detalhes do pedido: " + e.getMessage());
        }
    }
}
