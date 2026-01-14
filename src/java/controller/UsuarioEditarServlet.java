/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Usuario;
import util.Conexao;
import util.SenhaUtil;

@WebServlet("/usuario/editar")
public class UsuarioEditarServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException, ServletException {

        int id = Integer.parseInt(req.getParameter("id"));

        try (Connection con = Conexao.getConnection()) {

            PreparedStatement stmt = con.prepareStatement(
                "SELECT * FROM usuario WHERE id_usuario=?");
            stmt.setInt(1, id);

            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Usuario u = new Usuario();
                u.setIdUsuario(id);
                u.setNome(rs.getString("nome"));
                u.setEmail(rs.getString("email"));
                u.setTelefone(rs.getString("telefone"));
                u.setEndereco(rs.getString("endereco"));
                u.setTipo(rs.getString("tipo"));

                req.setAttribute("usuario", u);
                req.getRequestDispatcher("/editar_usuario.jsp").forward(req, resp);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try (Connection con = Conexao.getConnection()) {

            boolean alterarSenha = req.getParameter("senha") != null &&
                                   !req.getParameter("senha").isEmpty();

            String sql = alterarSenha ?
                "UPDATE usuario SET nome=?, email=?, telefone=?, endereco=?, tipo=?, senha=? WHERE id_usuario=?"
                :
                "UPDATE usuario SET nome=?, email=?, telefone=?, endereco=?, tipo=? WHERE id_usuario=?";

            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.setString(1, req.getParameter("nome"));
            stmt.setString(2, req.getParameter("email"));
            stmt.setString(3, req.getParameter("telefone"));
            stmt.setString(4, req.getParameter("endereco"));
            stmt.setString(5, req.getParameter("tipo"));

            if (alterarSenha) {
                stmt.setString(6, SenhaUtil.hash(req.getParameter("senha")));
                stmt.setInt(7, Integer.parseInt(req.getParameter("id")));
            } else {
                stmt.setInt(6, Integer.parseInt(req.getParameter("id")));
            }

            stmt.executeUpdate();
            resp.sendRedirect("listar");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
