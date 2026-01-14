package controller;



import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import model.Usuario;
import util.Conexao;
import util.SenhaUtil;

@WebServlet("/usuario/cadastrar")
public class UsuarioCadastrarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try (Connection con = Conexao.getConnection()) {

            String sql = "INSERT INTO usuario (nome, email, telefone, endereco, senha, tipo) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.setString(1, req.getParameter("nome"));
            stmt.setString(2, req.getParameter("email"));
            stmt.setString(3, req.getParameter("telefone"));
            stmt.setString(4, req.getParameter("endereco"));
            stmt.setString(5, SenhaUtil.hash(req.getParameter("senha")));
            stmt.setString(6, req.getParameter("tipo"));

            stmt.executeUpdate();
            resp.sendRedirect("listar");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
