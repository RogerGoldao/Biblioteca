package controller;

import model.Pedido;
import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/admin/pedidos")
public class AdminPedidosListarServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        List<Pedido> pedidos = new ArrayList<>();

        try (Connection con = Conexao.getConnection()) {
            String sql = "SELECT * FROM pedido ORDER BY data_pedido DESC";
            try (PreparedStatement stmt = con.prepareStatement(sql);
                 ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    Pedido p = new Pedido();
                    p.setIdPedido(rs.getInt("id_pedido"));
                    p.setIdUsuario(rs.getInt("id_usuario"));
                    p.setDataPedido(rs.getTimestamp("data_pedido"));
                    p.setMetodoPagamento(rs.getString("metodo_pagamento"));
                    p.setComprovativo(rs.getString("comprovativo"));
                    p.setEstado(rs.getString("estado"));
                    p.setTotal(rs.getDouble("total"));

                    pedidos.add(p);
                }
            }

            req.setAttribute("pedidos", pedidos);
            req.getRequestDispatcher("/admin/pedidos_listar.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao listar pedidos: " + e.getMessage());
        }
    }
}
