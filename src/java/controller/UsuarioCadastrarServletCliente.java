package controller;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.Conexao;
import util.SenhaUtil;

@WebServlet("/usuario/cadastrarCliente")
public class UsuarioCadastrarServletCliente extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        
        // Verificar se o email já existe
        try (Connection con = Conexao.getConnection()) {
            // Primeiro, verificar se o email já está cadastrado
            String checkSql = "SELECT COUNT(*) FROM usuario WHERE email = ?";
            PreparedStatement checkStmt = con.prepareStatement(checkSql);
            checkStmt.setString(1, req.getParameter("email"));
            ResultSet rs = checkStmt.executeQuery();
            
            if (rs.next() && rs.getInt(1) > 0) {
                // Email já cadastrado
                resp.sendRedirect(req.getContextPath() + "/criar_conta.jsp?error=email_exists");
                return;
            }
            
            // Se não existe, inserir o novo usuário
            String sql = "INSERT INTO usuario (nome, email, telefone, endereco, senha, tipo) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement stmt = con.prepareStatement(sql);

            stmt.setString(1, req.getParameter("nome"));
            stmt.setString(2, req.getParameter("email"));
            stmt.setString(3, req.getParameter("telefone"));
            stmt.setString(4, req.getParameter("endereco"));
            stmt.setString(5, SenhaUtil.hash(req.getParameter("senha")));
            String tipo = req.getParameter("tipo");
            if (tipo == null || (!"cliente".equals(tipo) && !"admin".equals(tipo))) {
                tipo = "cliente";
            }
            stmt.setString(6, tipo);

            stmt.executeUpdate();
            
            // Redirecionar para página de sucesso
            resp.sendRedirect(req.getContextPath() + "/sucesso.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            // Em caso de erro no banco
            resp.sendRedirect(req.getContextPath() + "/cadastro.jsp?error=database");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/cadastro.jsp?error=general");
        }
    }
}