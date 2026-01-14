package controller;

import model.ItemPedido;
import model.Produto;
import model.Pedido;
import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/pedido_detalhes")
public class PedidoDetalhesServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession s = req.getSession();
        Integer idUsuario = (Integer) s.getAttribute("idUsuario");

        if (idUsuario == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int idPedido = Integer.parseInt(req.getParameter("id"));
        List<ItemPedido> itens = new ArrayList<>();
        Pedido pedido = null;

        try (Connection con = Conexao.getConnection()) {
            
            // =============================================
            // 1. BUSCAR INFORMAÇÕES DO PEDIDO
            // =============================================
            String pedidoSql = 
                "SELECT p.id_pedido, p.data_pedido, p.metodo_pagamento, " +
                "p.estado, p.total, p.id_usuario, " +
                "u.nome as nome_usuario " +
                "FROM pedido p " +
                "JOIN usuario u ON p.id_usuario = u.id_usuario " +
                "WHERE p.id_pedido = ? AND p.id_usuario = ?";
            
            PreparedStatement pedidoPs = con.prepareStatement(pedidoSql);
            pedidoPs.setInt(1, idPedido);
            pedidoPs.setInt(2, idUsuario);
            
            ResultSet pedidoRs = pedidoPs.executeQuery();
            
            if (pedidoRs.next()) {
                pedido = new Pedido();
                pedido.setIdPedido(pedidoRs.getInt("id_pedido"));
                
                // Converter Timestamp para Date
                Timestamp timestamp = pedidoRs.getTimestamp("data_pedido");
                if (timestamp != null) {
                    pedido.setDataPedido(new java.util.Date(timestamp.getTime()));
                }
                
                pedido.setMetodoPagamento(pedidoRs.getString("metodo_pagamento"));
                pedido.setEstado(pedidoRs.getString("estado"));
                pedido.setTotal(pedidoRs.getDouble("total"));
                pedido.setIdUsuario(pedidoRs.getInt("id_usuario"));
            }
            
            pedidoRs.close();
            pedidoPs.close();

            // =============================================
            // 2. BUSCAR ITENS DO PEDIDO
            // =============================================
            String itensSql =
                "SELECT i.quantidade, i.preco_unit, i.subtotal, " +
                "p.id_produto, p.nome, p.imagem, p.descricao, p.preco " +
                "FROM item_pedido i " +
                "JOIN produto p ON i.id_produto = p.id_produto " +
                "WHERE i.id_pedido = ? " +
                "ORDER BY p.nome";
            
            PreparedStatement itensPs = con.prepareStatement(itensSql);
            itensPs.setInt(1, idPedido);
            
            ResultSet itensRs = itensPs.executeQuery();
            
            while (itensRs.next()) {
                Produto prod = new Produto();
                prod.setIdProduto(itensRs.getInt("id_produto"));
                prod.setNome(itensRs.getString("nome"));
                prod.setImagem(itensRs.getString("imagem"));
                prod.setDescricao(itensRs.getString("descricao"));
                prod.setPreco(itensRs.getDouble("preco"));

                ItemPedido item = new ItemPedido();
                item.setProduto(prod);
                item.setQuantidade(itensRs.getInt("quantidade"));
                item.setPrecoUnit(itensRs.getDouble("preco_unit"));
                item.setSubtotal(itensRs.getDouble("subtotal"));

                itens.add(item);
            }
            
            itensRs.close();
            itensPs.close();

            // =============================================
            // 3. PASSAR DADOS PARA A JSP
            // =============================================
            req.setAttribute("pedido", pedido);
            req.setAttribute("itens", itens);
            
            // Calcular total (como backup, caso não venha do banco)
            double totalCalculado = 0;
            for (ItemPedido item : itens) {
                totalCalculado += item.getSubtotal();
            }
            req.setAttribute("totalCalculado", totalCalculado);
            
            // Formatar data para exibição
            if (pedido != null && pedido.getDataPedido() != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
                String dataFormatada = sdf.format(pedido.getDataPedido());
                req.setAttribute("dataFormatada", dataFormatada);
            }
            
            req.getRequestDispatcher("pedido_detalhes.jsp").forward(req, resp);

        } catch (SQLException e) {
            e.printStackTrace();
            req.setAttribute("erro", "Erro ao buscar detalhes do pedido: " + e.getMessage());
            req.getRequestDispatcher("erro.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("erro", "Erro inesperado: " + e.getMessage());
            req.getRequestDispatcher("erro.jsp").forward(req, resp);
        }
    }
}