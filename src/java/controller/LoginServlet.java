package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import util.Conexao;
import util.SenhaUtil;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        String email = req.getParameter("email");
        String senha = req.getParameter("senha");

        try (Connection con = Conexao.getConnection()) {

            PreparedStatement stmt = con.prepareStatement(
                "SELECT id_usuario, nome, senha, tipo FROM usuario WHERE email=?"
            );
            stmt.setString(1, email);

            ResultSet rs = stmt.executeQuery();

            if (rs.next() && SenhaUtil.verificar(senha, rs.getString("senha"))) {

                HttpSession session = req.getSession();
                session.setAttribute("idUsuario", rs.getInt("id_usuario"));
                session.setAttribute("usuarioLogado", rs.getString("nome"));
                session.setAttribute("tipo", rs.getString("tipo"));

                // 🔀 REDIRECIONAMENTO POR TIPO
                if ("admin".equalsIgnoreCase(rs.getString("tipo"))) {
                    resp.sendRedirect(req.getContextPath() + "/home.jsp");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/home_cliente.jsp");
                }
                return;
            }

            // Login inválido
            resp.sendRedirect(req.getContextPath() + "/login.jsp?erro=1");

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/login.jsp?erro=2");
        }
    }
}
