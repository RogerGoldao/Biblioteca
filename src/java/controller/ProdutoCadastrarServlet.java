package controller;

import util.Conexao;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/produto/cadastrar")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 25 * 1024 * 1024, // 25MB
    maxRequestSize = 30 * 1024 * 1024)
public class ProdutoCadastrarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ensure we read form parameters as UTF-8
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try {
            String nome = req.getParameter("nome");
            String categoria = req.getParameter("categoria");
            String descricao = req.getParameter("descricao");
            String precoParam = req.getParameter("preco");
            double preco = 0.0;
            if (precoParam != null && !precoParam.isEmpty()) {
                try {
                    preco = Double.parseDouble(precoParam);
                } catch (NumberFormatException nfe) {
                    preco = 0.0;
                }
            }
            // handle uploaded files: imagem (capa) and arquivo_pdf (opcional)
            Part imagemPart = req.getPart("imagem");
            Part pdfPart = req.getPart("arquivo_pdf");
            String imagem = "";
            String arquivoPdf = "";

            if (imagemPart != null && imagemPart.getSize() > 0) {
                String submittedFileName = Paths.get(imagemPart.getSubmittedFileName()).getFileName().toString();
                String safeFileName = submittedFileName.replaceAll("[\\/:*?\"<>|]", "_");
                String uploadsPath = getServletContext().getRealPath("/uploads");
                File uploadsDir = new File(uploadsPath);
                if (!uploadsDir.exists()) uploadsDir.mkdirs();
                File file = new File(uploadsDir, safeFileName);
                try (InputStream is = imagemPart.getInputStream()) {
                    Files.copy(is, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
                }
                imagem = safeFileName;
            }

            if (pdfPart != null && pdfPart.getSize() > 0) {
                String submittedFileName = Paths.get(pdfPart.getSubmittedFileName()).getFileName().toString();
                String contentType = pdfPart.getContentType();
                if (contentType == null || !contentType.equalsIgnoreCase("application/pdf")) {
                    resp.getWriter().println("Erro: arquivo_pdf deve ser um PDF.");
                    return;
                }
                String safeFileName = submittedFileName.replaceAll("[\\/:*?\"<>|]", "_");
                String uploadsPath = getServletContext().getRealPath("/uploads");
                File uploadsDir = new File(uploadsPath);
                if (!uploadsDir.exists()) uploadsDir.mkdirs();
                File file = new File(uploadsDir, safeFileName);
                try (InputStream is = pdfPart.getInputStream()) {
                    Files.copy(is, file.toPath(), StandardCopyOption.REPLACE_EXISTING);
                }
                arquivoPdf = safeFileName;
            }
            String autor = req.getParameter("autor");
            String quantidadeParam = req.getParameter("quantidade");
            if (quantidadeParam == null || quantidadeParam.isEmpty()) {
                quantidadeParam = req.getParameter("estoque");
            }
            int quantidade = 0;
            if (quantidadeParam != null && !quantidadeParam.isEmpty()) {
                quantidade = Integer.parseInt(quantidadeParam);
            }

            Connection con = Conexao.getConnection();

            String sql = "INSERT INTO produto (nome, categoria, descricao, preco, estoque, imagem, arquivo_pdf, autor, quantidade) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, nome);
            stmt.setString(2, categoria);
            stmt.setString(3, descricao);
            stmt.setDouble(4, preco);
            // manter coluna estoque por compatibilidade, copiar a quantidade para estoque
            stmt.setInt(5, quantidade);
            stmt.setString(6, imagem);
            stmt.setString(7, arquivoPdf);
            stmt.setString(8, autor);
            stmt.setInt(9, quantidade);

            stmt.executeUpdate();

            stmt.close();
            con.close();

            resp.sendRedirect(req.getContextPath() + "/produto/listar");

        } catch (Exception e) {
            e.printStackTrace(resp.getWriter());
            resp.getWriter().println("Erro ao cadastrar livro: " + e.getMessage());
        }
    }
}
