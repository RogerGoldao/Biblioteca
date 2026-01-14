package controller;

import util.Conexao;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Carrinho;

@WebServlet("/pedido/finalizar")
public class PedidoFinalizarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        String tipoSess = (String) session.getAttribute("tipo");
        if (tipoSess != null && "admin".equalsIgnoreCase(tipoSess)) {
            resp.sendRedirect(req.getContextPath() + "/produto/listar?error=admin_not_allowed");
            return;
        }

        int idUsuario = Integer.parseInt(req.getParameter("id_usuario"));
        String metodo = req.getParameter("metodo_pagamento");

        try (Connection con = Conexao.getConnection()) {

            con.setAutoCommit(false); // TRANSAÇÃO

            // 1️⃣ Buscar carrinho
            String sqlCarrinho =
                "SELECT c.id_produto, c.quantidade, p.preco " +
                "FROM carrinho c JOIN produto p ON c.id_produto=p.id_produto " +
                "WHERE c.id_usuario=?";

            PreparedStatement psCarrinho = con.prepareStatement(sqlCarrinho);
            psCarrinho.setInt(1, idUsuario);
            ResultSet rs = psCarrinho.executeQuery();

            List<Carrinho> itens = new ArrayList<>();
            double total = 0;

            while (rs.next()) {
                Carrinho c = new Carrinho();
                c.setIdProduto(rs.getInt("id_produto"));
                c.setQuantidade(rs.getInt("quantidade"));
                c.setPreco(rs.getDouble("preco")); // cria este atributo no model
                total += c.getPreco() * c.getQuantidade();
                itens.add(c);
            }

            if (itens.isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/carrinho.jsp");
                return;
            }

            // 2️⃣ Inserir pedido
            String sqlPedido =
                "INSERT INTO pedido (id_usuario, metodo_pagamento, total) VALUES (?,?,?)";

            PreparedStatement psPedido =
                con.prepareStatement(sqlPedido, Statement.RETURN_GENERATED_KEYS);
            psPedido.setInt(1, idUsuario);
            psPedido.setString(2, metodo);
            psPedido.setDouble(3, total);
            psPedido.executeUpdate();

            ResultSet rsPedido = psPedido.getGeneratedKeys();
            rsPedido.next();
            int idPedido = rsPedido.getInt(1);

            // 3️⃣ Inserir itens
            String sqlItem =
                "INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unit, subtotal) " +
                "VALUES (?,?,?,?,?)";

            PreparedStatement psItem = con.prepareStatement(sqlItem);

            for (Carrinho c : itens) {
                double subtotal = c.getPreco() * c.getQuantidade();
                psItem.setInt(1, idPedido);
                psItem.setInt(2, c.getIdProduto());
                psItem.setInt(3, c.getQuantidade());
                psItem.setDouble(4, c.getPreco());
                psItem.setDouble(5, subtotal);
                psItem.executeUpdate();
            }

            // 4️⃣ Limpar carrinho
            PreparedStatement psLimpar =
                con.prepareStatement("DELETE FROM carrinho WHERE id_usuario=?");
            psLimpar.setInt(1, idUsuario);
            psLimpar.executeUpdate();

            con.commit();

            resp.sendRedirect(req.getContextPath() + "/pedido_sucesso.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao finalizar pedido: " + e.getMessage());
        }
    }
}
