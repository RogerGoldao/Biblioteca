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

@WebServlet("/carrinhoAdmin")
public class CarrinhoServletAdmin extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");

        if (idUsuario == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        List<Produto> produtos = new ArrayList<>();
        List<Carrinho> carrinho = new ArrayList<>();

        try (Connection con = Conexao.getConnection()) {

            // Produtos
            PreparedStatement psProd = con.prepareStatement(
                "SELECT * FROM produto WHERE estoque > 0");
            ResultSet rsProd = psProd.executeQuery();

            while (rsProd.next()) {
                Produto p = new Produto();
                p.setIdProduto(rsProd.getInt("id_produto"));
                p.setNome(rsProd.getString("nome"));
                p.setPreco(rsProd.getDouble("preco"));
                produtos.add(p);
            }

            // Carrinho
            PreparedStatement psCar = con.prepareStatement(
                "SELECT c.*, p.nome, p.preco " +
                "FROM carrinho c JOIN produto p ON p.id_produto = c.id_produto " +
                "WHERE c.id_usuario=?");
            psCar.setInt(1, idUsuario);
            ResultSet rsCar = psCar.executeQuery();

            while (rsCar.next()) {
                Produto p = new Produto();
                p.setNome(rsCar.getString("nome"));
                p.setPreco(rsCar.getDouble("preco"));

                Carrinho c = new Carrinho();
                c.setIdCarrinho(rsCar.getInt("id_carrinho"));
                c.setQuantidade(rsCar.getInt("quantidade"));
                c.setProduto(p);

                carrinho.add(c);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("produtos", produtos);
        req.setAttribute("carrinho", carrinho);
        req.getRequestDispatcher("carrinho_admin.jsp").forward(req, resp);
    }
}
