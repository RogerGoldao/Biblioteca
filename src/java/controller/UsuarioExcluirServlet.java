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
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import util.Conexao;

@WebServlet("/usuario/excluir")
public class UsuarioExcluirServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        try (Connection con = Conexao.getConnection()) {

            PreparedStatement stmt = con.prepareStatement(
                "DELETE FROM usuario WHERE id_usuario=?");
            stmt.setInt(1, Integer.parseInt(req.getParameter("id")));

            stmt.executeUpdate();
            resp.sendRedirect("listar");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
