package controller;

import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/admin/pedido_estado")
public class PedidoAlterarEstadoServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int idPedido = Integer.parseInt(req.getParameter("id_pedido"));
        String estado = req.getParameter("estado");

        try (Connection con = Conexao.getConnection()) {
            String sql = "UPDATE pedido SET estado=? WHERE id_pedido=?";
            try (PreparedStatement stmt = con.prepareStatement(sql)) {
                stmt.setString(1, estado);
                stmt.setInt(2, idPedido);
                stmt.executeUpdate();
            }

            resp.sendRedirect(req.getContextPath() + "/admin/pedidos");

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao atualizar estado do pedido: " + e.getMessage());
        }
    }
}
