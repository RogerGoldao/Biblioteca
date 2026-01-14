package controller;

import util.Conexao;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/carrinho/adicionarAdmin")
public class CarrinhoAdicionarServletAdmin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        String tipo = (String) session.getAttribute("tipo");

        // Impedir que administradores adicionem itens ao carrinho (política)
        if (tipo != null && "admin".equalsIgnoreCase(tipo)) {
            resp.sendRedirect(req.getContextPath() + "/produto/listar?error=admin_not_allowed");
            return;
        }

        int idProduto = Integer.parseInt(req.getParameter("id_produto"));
        int quantidade = Integer.parseInt(req.getParameter("quantidade"));

        try (Connection con = Conexao.getConnection()) {

            // Verifica se já existe
            PreparedStatement check = con.prepareStatement(
                "SELECT id_carrinho, quantidade FROM carrinho WHERE id_usuario=? AND id_produto=?");
            check.setInt(1, idUsuario);
            check.setInt(2, idProduto);
            ResultSet rs = check.executeQuery();

            if (rs.next()) {
                PreparedStatement up = con.prepareStatement(
                    "UPDATE carrinho SET quantidade=? WHERE id_carrinho=?");
                up.setInt(1, rs.getInt("quantidade") + quantidade);
                up.setInt(2, rs.getInt("id_carrinho"));
                up.executeUpdate();
            } else {
                PreparedStatement ins = con.prepareStatement(
                    "INSERT INTO carrinho (id_usuario, id_produto, quantidade) VALUES (?,?,?)");
                ins.setInt(1, idUsuario);
                ins.setInt(2, idProduto);
                ins.setInt(3, quantidade);
                ins.executeUpdate();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        resp.sendRedirect(req.getContextPath() + "/carrinhoAdmin");
    }
}
