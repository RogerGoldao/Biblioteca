/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import model.Carrinho;
import model.Produto;
import util.Conexao;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import model.Pedido;


@WebServlet("/meus_pedidos")
public class MeusPedidosServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession s = req.getSession();
        Integer idUsuario = (Integer) s.getAttribute("idUsuario");

        if (idUsuario == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        List<Pedido> pedidos = new ArrayList<>();

        try (Connection con = Conexao.getConnection()) {

            String sql = "SELECT * FROM pedido WHERE id_usuario=? ORDER BY data_pedido DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, idUsuario);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Pedido p = new Pedido();
                p.setIdPedido(rs.getInt("id_pedido"));
                p.setMetodoPagamento(rs.getString("metodo_pagamento"));
                p.setEstado(rs.getString("estado"));
                p.setTotal(rs.getDouble("total"));
                p.setDataPedido(rs.getTimestamp("data_pedido"));

                pedidos.add(p);
            }

            req.setAttribute("pedidos", pedidos);
            req.getRequestDispatcher("meus_pedidos.jsp").forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
