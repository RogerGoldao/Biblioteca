package controller;

import util.Conexao;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/carrinho/atualizarAdmin")
public class CarrinhoAtualizarServletAdmin extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("id_carrinho");
        String qtdStr = req.getParameter("quantidade");

        if (idStr != null && qtdStr != null) {
            int idCarrinho = Integer.parseInt(idStr);
            int qtd = Integer.parseInt(qtdStr);

            try (Connection con = Conexao.getConnection()) {
                String sql = "UPDATE carrinho SET quantidade=? WHERE id_carrinho=?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, qtd);
                    ps.setInt(2, idCarrinho);
                    ps.executeUpdate();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        resp.sendRedirect(req.getContextPath() + "/carrinhoAdmin");
    }
}
