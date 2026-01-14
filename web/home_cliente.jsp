<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.Conexao" %>
<%
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

   
    int totalProdutos = 0;
    int cartCount = 0;
    try {
        Integer idUsuario = (Integer) session.getAttribute("idUsuario");
        if (idUsuario != null) {
            java.sql.Connection __con = util.Conexao.getConnection();
            PreparedStatement __ps = __con.prepareStatement("SELECT COALESCE(SUM(quantidade),0) AS total FROM carrinho WHERE id_usuario = ?");
            __ps.setInt(1, idUsuario);
            ResultSet __rs = __ps.executeQuery();
            if (__rs.next()) cartCount = __rs.getInt("total");
            __rs.close(); __ps.close(); __con.close();
        }
    } catch (Exception __e) {
        // ignore
    }
 

    Connection con = null;
    Statement st = null;
    ResultSet rs = null;

    try {
        con = Conexao.getConnection();
        st = con.createStatement();

             // Total produtos (livros)
        rs = st.executeQuery("SELECT COUNT(*) AS total FROM produto");
        if (rs.next()) totalProdutos = rs.getInt("total");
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
%>

<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2><i class="fa-solid fa-book"></i> Biblioteca Online</h2>

   
    <a href="${pageContext.request.contextPath}/produto/listar_1">
        <i class="fa-solid fa-book"></i> Livros
    </a>
        
    <a href="${pageContext.request.contextPath}/carrinho">
       <i class="fa-solid fa-shopping-cart" style="position:relative; display:inline-block;">
          <span class="cart-count" style="position:absolute; top:-8px; right:-8px; background:#e74c3c; color:white; font-size:12px; width:18px; height:18px; border-radius:50%; display:inline-flex; align-items:center; justify-content:center;"><%= cartCount %></span>
       </i>
        <span>Carrinho</span>
    </a>    

    <a href="${pageContext.request.contextPath}/meus_pedidos">
        <i class="fa-solid fa-book"></i> Meus Empréstimos
    </a>
        
    <a href="${pageContext.request.contextPath}/logout">
          <i class="fa-solid fa-cog"></i>
          <span>sair</span>
    </a>   
</div>
    
    
<!-- HEADER -->
<div class="header">
    <div class="header-left">
        <h2>Dashboard</h2>
    </div>
    <div class="header-right dropdown">
        <i class="fa-solid fa-user-circle user-icon"></i>
        <span><%= usuario %></span>
        <div class="dropdown-content">
            <p>Perfil: <b><%= tipo %></b></p>
            <a href="${pageContext.request.contextPath}/logout">Sair</a>
        </div>
    </div>
</div>

<!-- MAIN -->
<div class="main">

   

    <a href="${pageContext.request.contextPath}/produto/listar_1" class="card">
        <i class="fa-solid fa-book-open card-icon"></i>
        <h3>Livros</h3>
        <p>Total de livros: <b><%= totalProdutos %></b></p>
    </a>

        <a href="${pageContext.request.contextPath}/meus_pedidos" class="card">
                <i class="fa-solid fa-book card-icon"></i>
                    <h3>Meus Empréstimos</h3>
        </a>
    
        <a href="${pageContext.request.contextPath}/carrinho" class="card">
                <i class="fa-solid fa-shopping-cart card-icon"></i>
                    <h3>Carrinho</h3>
         </a>
  
</div>

</body>
</html>
<script>
    function toggleMeusLivros() {
        var content = document.getElementById('meusLivrosContent');
        var icon = document.getElementById('meusLivrosToggleIcon');
        if (!content) return;
        if (content.style.display === 'none' || content.style.display === '') {
            content.style.display = 'block';
            if (icon) { icon.classList.remove('fa-chevron-down'); icon.classList.add('fa-chevron-up'); }
        } else {
            content.style.display = 'none';
            if (icon) { icon.classList.remove('fa-chevron-up'); icon.classList.add('fa-chevron-down'); }
        }
    }
</script>
</html>

<!-- Meus Livros (livros pagos do usuário) - moved to bottom -->
<div class="meus-livros-container" style="max-width:1200px; margin:30px auto; padding:0 20px;">
    <div style="display:flex; align-items:center; justify-content:space-between;">
        <h2 style="color:#6B4C3B; margin-bottom:0;">Meus Livros</h2>
        <button id="meusLivrosToggleBottom" onclick="toggleMeusLivrosBottom()" style="background:none;border:none;cursor:pointer;font-size:18px;color:#6B4C3B;">
            <i id="meusLivrosToggleIconBottom" class="fa-solid fa-chevron-down"></i>
        </button>
    </div>
    <div id="meusLivrosContentBottom" style="background:white; padding:20px; border-radius:10px; box-shadow:0 2px 10px rgba(0,0,0,0.04); display:none;">
        <%
            Integer idUsuario = (Integer) session.getAttribute("idUsuario");
            if (idUsuario != null) {
                java.sql.Connection __con2 = null;
                PreparedStatement __ps2 = null;
                ResultSet __rs2 = null;
                try {
                    __con2 = util.Conexao.getConnection();
                    __ps2 = __con2.prepareStatement(
                        "SELECT DISTINCT p.* FROM produto p " +
                        "JOIN item_pedido i ON i.id_produto=p.id_produto " +
                        "JOIN pedido pe ON i.id_pedido=pe.id_pedido " +
                        "WHERE pe.id_usuario=? AND pe.estado='pago' ORDER BY p.nome");
                    __ps2.setInt(1, idUsuario);
                    __rs2 = __ps2.executeQuery();
                    boolean any = false;
        %>
        <div id="meusLivrosGridBottom" style="display:grid; grid-template-columns:repeat(auto-fill,minmax(220px,1fr)); gap:18px;">
            <% while (__rs2.next()) { any = true; String nome = __rs2.getString("nome"); String imagem = __rs2.getString("imagem"); String arquivo = ""; try { arquivo = __rs2.getString("arquivo_pdf"); } catch(Exception ex){ arquivo = null; } String autor = ""; try{ autor = __rs2.getString("autor"); } catch(Exception ex){ autor = null; } %>
            <div class="meu-livro-card" style="background:#fafafa; padding:12px; border-radius:8px; display:flex; flex-direction:column; gap:10px;">
                <div style="height:140px; display:flex; align-items:center; justify-content:center; background:#fff; border-radius:6px; overflow:hidden;">
                    <% if (imagem != null && !imagem.isEmpty()) { %>
                        <img src="${pageContext.request.contextPath}/uploads/<%= imagem %>" style="max-width:100%; max-height:100%; object-fit:contain;" alt="<%= nome %>">
                    <% } else { %>
                        <i class="fa-solid fa-book" style="font-size:48px; color:#cfcfcf;"></i>
                    <% } %>
                </div>
                <div style="flex:1;">
                    <div style="font-weight:700; color:#333;"><%= nome %></div>
                    <div style="color:#666; font-size:13px; margin-top:6px;">Autor: <strong><%= (autor!=null && !autor.isEmpty())?autor:"-" %></strong></div>
                </div>
                <div style="display:flex; gap:8px;">
                    <% if (arquivo != null && !arquivo.trim().isEmpty()) { %>
                        <a href="${pageContext.request.contextPath}/uploads/<%= arquivo %>" target="_blank" class="btn-ler" style="flex:1; padding:10px; background:#6B4C3B; color:white; text-align:center; border-radius:6px; text-decoration:none;">Ler online</a>
                        <a href="${pageContext.request.contextPath}/uploads/<%= arquivo %>" download class="btn-baixar" style="flex:1; padding:10px; background:#f5f5f5; color:#6B4C3B; text-align:center; border-radius:6px; text-decoration:none; border:1px solid #e6e6e6;">Baixar</a>
                    <% } else { %>
                        <div style="flex:1; padding:10px; background:#f9f9f9; color:#777; text-align:center; border-radius:6px;">Sem anexo disponível</div>
                    <% } %>
                </div>
            </div>
            <% } %>
        </div>
        <%
                    if (!any) {
        %>
            <div style="padding:18px; color:#666;">Você ainda não possui livros pagos disponíveis para leitura.</div>
        <%
                    }
                } catch (Exception e) {
                    out.println("Erro ao carregar seus livros: " + e.getMessage());
                } finally {
                    if (__rs2 != null) try { __rs2.close(); } catch(Exception ex) {}
                    if (__ps2 != null) try { __ps2.close(); } catch(Exception ex) {}
                    if (__con2 != null) try { __con2.close(); } catch(Exception ex) {}
                }
            } else {
        %>
            <div style="padding:18px; color:#666;">Faça login para ver seus livros.</div>
        <%
            }
        %>
    </div>
</div>

<script>
    function toggleMeusLivrosBottom() {
        var content = document.getElementById('meusLivrosContentBottom');
        var icon = document.getElementById('meusLivrosToggleIconBottom');
        if (!content) return;
        if (content.style.display === 'none' || content.style.display === '') {
            content.style.display = 'block';
            if (icon) { icon.classList.remove('fa-chevron-down'); icon.classList.add('fa-chevron-up'); }
        } else {
            content.style.display = 'none';
            if (icon) { icon.classList.remove('fa-chevron-up'); icon.classList.add('fa-chevron-down'); }
        }
    }
</script>
