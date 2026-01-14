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

@WebServlet("/produto/atualizar")
@MultipartConfig(fileSizeThreshold = 1024 * 1024, // 1MB
    maxFileSize = 20 * 1024 * 1024, // 20MB
    maxRequestSize = 50 * 1024 * 1024) // 50MB total request
public class ProdutoAtualizarServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // ensure we read form parameters as UTF-8
        req.setCharacterEncoding("UTF-8");
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");

        try (Connection con = Conexao.getConnection()) {

            String quantidadeParam = req.getParameter("quantidade");
            if (quantidadeParam == null || quantidadeParam.isEmpty()) {
                quantidadeParam = req.getParameter("estoque");
            }
            int quantidade = 0;
            if (quantidadeParam != null && !quantidadeParam.isEmpty()) {
                quantidade = Integer.parseInt(quantidadeParam);
            }

            String autor = req.getParameter("autor");

            // handle uploaded files; if none, keep imagem_atual and arquivo_pdf_atual
            Part imagemPart = req.getPart("imagem");
            Part pdfPart = req.getPart("arquivo_pdf");
            String imagem = req.getParameter("imagem_atual");
            String arquivoPdf = req.getParameter("arquivo_pdf_atual");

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

            String sql = "UPDATE produto SET nome=?, categoria=?, preco=?, estoque=?, imagem=?, arquivo_pdf=?, autor=?, quantidade=? WHERE id_produto=?";

            PreparedStatement stmt = con.prepareStatement(sql);
            stmt.setString(1, req.getParameter("nome"));
            stmt.setString(2, req.getParameter("categoria"));

            String precoParam = req.getParameter("preco");
            double preco = 0.0;
            if (precoParam != null && !precoParam.isEmpty()) {
                try {
                    preco = Double.parseDouble(precoParam);
                } catch (NumberFormatException nfe) {
                    preco = 0.0;
                }
            }
            stmt.setDouble(3, preco);

            // manter estoque por compatibilidade
            stmt.setInt(4, quantidade);
            stmt.setString(5, imagem);
            // ensure arquivo_pdf is bound to parameter 6
            stmt.setString(6, arquivoPdf);
            // autor is parameter 7
            stmt.setString(7, autor);
            // quantidade is parameter 8
            stmt.setInt(8, quantidade);
            // id_produto is parameter 9
            String idParam = req.getParameter("id_produto");
            stmt.setInt(9, Integer.parseInt(idParam));

            stmt.executeUpdate();

            resp.sendRedirect(req.getContextPath() + "/produto/listar");

        } catch (Exception e) {
            e.printStackTrace(resp.getWriter());
            resp.getWriter().println("Erro ao atualizar livro: " + e.getMessage());
        }
    }
}
