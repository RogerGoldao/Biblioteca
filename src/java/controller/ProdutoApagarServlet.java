package controller;

import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/produto/apagar")
public class ProdutoApagarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id_produto"));

        try (Connection con = Conexao.getConnection()) {

            // check for dependent order items
            try (PreparedStatement check = con.prepareStatement("SELECT COUNT(*) FROM item_pedido WHERE id_produto=?")) {
                check.setInt(1, id);
                java.sql.ResultSet rs = check.executeQuery();
                if (rs.next()) {
                    int count = rs.getInt(1);
                    if (count > 0) {
                        // refuse deletion to preserve order integrity
                        resp.getWriter().println("Erro ao apagar livro: existem " + count + " item(s) de pedido referenciando este produto. Remova-os antes de apagar o produto.");
                        return;
                    }
                }
            }

            try (PreparedStatement stmt = con.prepareStatement("DELETE FROM produto WHERE id_produto=?")) {
                stmt.setInt(1, id);
                int deleted = stmt.executeUpdate();
                if (deleted > 0) {
                    resp.sendRedirect(req.getContextPath() + "/produto/listar");
                } else {
                    resp.getWriter().println("Erro ao apagar livro: produto não encontrado.");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            resp.getWriter().println("Erro ao apagar livro: " + e.getMessage());
        }
    }
}
