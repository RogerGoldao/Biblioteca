<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*, util.Conexao" %>
<%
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
%>

<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>

<!-- SIDEBAR -->
  <!-- Sidebar -->
    <div class="sidebar">
        <h2><i class="fa-solid fa-book"></i> Biblioteca Online</h2>
        
        <a href="${pageContext.request.contextPath}/home.jsp" class="active">
            <i class="fa-solid fa-home"></i>
            <span>Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/produto/listar">
            <i class="fa-solid fa-book"></i>
            <span>Livros</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/usuario/listar" >
            <i class="fa-solid fa-users"></i>
            <span>Usuários</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/admin/pedidos">
            <i class="fa-solid fa-book-reader"></i>
            <span>Empréstimos</span>
        </a>
        
         <a href="${pageContext.request.contextPath}/carrinhoAdmin">
            <i class="fa-solid fa-cart-shopping"></i>
            <span>Carrinho</span>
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

    <a href="${pageContext.request.contextPath}/usuario/listar" class="card">
        <i class="fa-solid fa-users card-icon"></i>
        <h3>Usuários</h3>
        <p>Total: <b><%= totalUsuarios %></b></p>
    </a>

    <a href="${pageContext.request.contextPath}/produto/listar" class="card">
        <i class="fa-solid fa-book-open card-icon"></i>
        <h3>Livros</h3>
        <p>Total de livros: <b><%= totalProdutos %></b></p>
    </a>

    <a href="${pageContext.request.contextPath}/admin/pedidos" class="card">
        <i class="fa-solid fa-book-reader card-icon"></i>
        <h3>Empréstimos</h3>
        <p>Total: <b><%= totalPedidos %></b></p>
    </a>
    
    
    <a href="${pageContext.request.contextPath}/carrinhoAdmin" class="card">
       <i class="fa-solid fa-cart-shopping card-icon"></i>
        <h3>Carrinho</h3>
    </a>
  

</div>

</body>
</html>
