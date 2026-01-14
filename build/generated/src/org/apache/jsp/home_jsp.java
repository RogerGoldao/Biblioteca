package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;
import util.Conexao;

public final class home_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
      out.write('\n');

    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    int totalUsuarios = 0;
    int totalProdutos = 0;
    int totalPedidos = 0;

    Connection con = null;
    Statement st = null;
    ResultSet rs = null;

    try {
        con = Conexao.getConnection();
        st = con.createStatement();

        // Total usuários
        rs = st.executeQuery("SELECT COUNT(*) AS total FROM usuario");
        if (rs.next()) totalUsuarios = rs.getInt("total");
        rs.close();

        // Total produtos (livros)
        rs = st.executeQuery("SELECT COUNT(*) AS total FROM produto");
        if (rs.next()) totalProdutos = rs.getInt("total");
        rs.close();

        // Total pedidos (empréstimos)
        rs = st.executeQuery("SELECT COUNT(*) AS total FROM pedido");
        if (rs.next()) totalPedidos = rs.getInt("total");
        rs.close();

        st.close();
        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) try { rs.close(); } catch(Exception e) {}
        if (st != null) try { st.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }

      out.write("\n");
      out.write("\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>Dashboard</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css\">\n");
      out.write("    <link rel=\"stylesheet\" href=\"assets/css/style.css\">\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("<!-- SIDEBAR -->\n");
      out.write("  <!-- Sidebar -->\n");
      out.write("    <div class=\"sidebar\">\n");
      out.write("        <h2><i class=\"fa-solid fa-book\"></i> Biblioteca Online</h2>\n");
      out.write("        \n");
      out.write("        <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/home.jsp\" class=\"active\">\n");
      out.write("            <i class=\"fa-solid fa-home\"></i>\n");
      out.write("            <span>Dashboard</span>\n");
      out.write("        </a>\n");
      out.write("        \n");
      out.write("        <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/produto/listar\">\n");
      out.write("            <i class=\"fa-solid fa-book\"></i>\n");
      out.write("            <span>Livros</span>\n");
      out.write("        </a>\n");
      out.write("        \n");
      out.write("        <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/usuario/listar\" >\n");
      out.write("            <i class=\"fa-solid fa-users\"></i>\n");
      out.write("            <span>Usuários</span>\n");
      out.write("        </a>\n");
      out.write("        \n");
      out.write("        <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/admin/pedidos\">\n");
      out.write("            <i class=\"fa-solid fa-book-reader\"></i>\n");
      out.write("            <span>Empréstimos</span>\n");
      out.write("        </a>\n");
      out.write("        \n");
      out.write("         <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/carrinhoAdmin\">\n");
      out.write("            <i class=\"fa-solid fa-book\"></i>\n");
      out.write("            <span>Empréstimos</span>\n");
      out.write("        </a>\n");
      out.write("            \n");
      out.write("              \n");
      out.write("        <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/logout\">\n");
      out.write("            <i class=\"fa-solid fa-cog\"></i>\n");
      out.write("            <span>sair</span>\n");
      out.write("        </a>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("<!-- HEADER -->\n");
      out.write("<div class=\"header\">\n");
      out.write("    <div class=\"header-left\">\n");
      out.write("        <h2>Dashboard</h2>\n");
      out.write("    </div>\n");
      out.write("    <div class=\"header-right dropdown\">\n");
      out.write("        <i class=\"fa-solid fa-user-circle user-icon\"></i>\n");
      out.write("        <span>");
      out.print( usuario );
      out.write("</span>\n");
      out.write("        <div class=\"dropdown-content\">\n");
      out.write("            <p>Perfil: <b>");
      out.print( tipo );
      out.write("</b></p>\n");
      out.write("            <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/logout\">Sair</a>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("<!-- MAIN -->\n");
      out.write("<div class=\"main\">\n");
      out.write("\n");
      out.write("    <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/usuario/listar\" class=\"card\">\n");
      out.write("        <i class=\"fa-solid fa-users card-icon\"></i>\n");
      out.write("        <h3>Usuários</h3>\n");
      out.write("        <p>Total: <b>");
      out.print( totalUsuarios );
      out.write("</b></p>\n");
      out.write("    </a>\n");
      out.write("\n");
      out.write("    <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/produto/listar\" class=\"card\">\n");
      out.write("        <i class=\"fa-solid fa-book-open card-icon\"></i>\n");
      out.write("        <h3>Livros</h3>\n");
      out.write("        <p>Total de livros: <b>");
      out.print( totalProdutos );
      out.write("</b></p>\n");
      out.write("    </a>\n");
      out.write("\n");
      out.write("    <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/admin/pedidos\" class=\"card\">\n");
      out.write("        <i class=\"fa-solid fa-book-reader card-icon\"></i>\n");
      out.write("        <h3>Empréstimos</h3>\n");
      out.write("        <p>Total: <b>");
      out.print( totalPedidos );
      out.write("</b></p>\n");
      out.write("    </a>\n");
      out.write("    \n");
      out.write("    \n");
      out.write("     <a href=\"");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${pageContext.request.contextPath}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("/carrinhoAdmin\" class=\"card\">\n");
      out.write("        <i class=\"fa-solid fa-book card-icon\"></i>\n");
      out.write("          <h3>Empréstimos</h3>\n");
      out.write("     </a>\n");
      out.write("  \n");
      out.write("\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
