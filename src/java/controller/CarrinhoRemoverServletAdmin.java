package controller;

import util.Conexao;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/carrinho/removerAdmin")
public class CarrinhoRemoverServletAdmin extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("id_carrinho");
        if (idStr != null) {
            int idCarrinho = Integer.parseInt(idStr);
            try (Connection con = Conexao.getConnection()) {
                String sql = "DELETE FROM carrinho WHERE id_carrinho=?";
                try (PreparedStatement ps = con.prepareStatement(sql)) {
                    ps.setInt(1, idCarrinho);
                    ps.executeUpdate();
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        resp.sendRedirect(req.getContextPath() + "/carrinhoAdmin");
    }
}
