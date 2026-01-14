<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Produto, java.sql.*" %>

<%
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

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
%>
<!DOCTYPE html>
<html>
<head>
    <title>Catálogo de Livros | Biblioteca Online</title>
    
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background-color: #f8f4e9;
            color: #5a4a3f;
            line-height: 1.6;
        }
        
        /* Header */
        .header {
            background-color: #fff;
            box-shadow: 0 2px 15px rgba(139, 87, 42, 0.08);
            padding: 15px 0;
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        
        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            text-decoration: none;
        }
        
        .logo i {
            font-size: 28px;
            color: #8B572A;
            margin-right: 10px;
        }
        
        .logo-text {
            font-size: 24px;
            font-weight: 700;
            color: #8B572A;
        }
        
        .nav-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .nav-icon {
            font-size: 20px;
            color: #5a4a3f;
            text-decoration: none;
            position: relative;
            transition: color 0.3s;
        }
        
        .nav-icon:hover {
            color: #8B572A;
        }
        
        .cart-count {
            position: absolute;
            top: -8px;
            right: -8px;
            background-color: #e74c3c;
            color: white;
            font-size: 12px;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .user-info {
            color: #8B572A;
            font-weight: 500;
        }
        
        /* Container principal */
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        
        /* Cabeçalho da página */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
        }
        
        .page-header h2 {
            color: #8B572A;
            font-size: 28px;
            font-weight: 700;
        }
        
        .welcome-message {
            background-color: #f0e6d6;
            padding: 15px 25px;
            border-radius: 8px;
            color: #5a4a3f;
            font-size: 16px;
            border-left: 4px solid #8B572A;
        }
        
        .welcome-message strong {
            color: #8B572A;
        }
        
        /* Filtros */
        .filters {
            background-color: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: 0 5px 15px rgba(139, 87, 42, 0.1);
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: center;
        }
        
        .filter-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .filter-group label {
            font-weight: 500;
            color: #5a4a3f;
            font-size: 14px;
        }
        
        .filter-select {
            padding: 10px 15px;
            border: 1px solid #e0d6c9;
            border-radius: 6px;
            background-color: #f9f7f2;
            color: #5a4a3f;
            font-size: 14px;
            min-width: 150px;
        }
        
        .filter-select:focus {
            outline: none;
            border-color: #8B572A;
        }
        
        .search-box {
            flex: 1;
            max-width: 300px;
        }
        
        .search-input {
            width: 100%;
            padding: 10px 15px 10px 40px;
            border: 1px solid #e0d6c9;
            border-radius: 6px;
            background-color: #f9f7f2;
            color: #5a4a3f;
            font-size: 14px;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%235a4a3f' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3ccircle cx='11' cy='11' r='8'%3e%3c/circle%3e%3cpath d='m21 21-4.35-4.35'%3e%3c/path%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: left 12px center;
            background-size: 18px;
        }
        
        /* Grid de produtos */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        
        .product-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(139, 87, 42, 0.1);
            transition: transform 0.3s, box-shadow 0.3s;
            display: flex;
            flex-direction: column;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(139, 87, 42, 0.15);
        }
        
        .product-image {
            height: 200px;
            background-color: #f0e6d6;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        
        .product-image img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
            transition: transform 0.5s;
        }
        
        .product-card:hover .product-image img {
            transform: scale(1.05);
        }
        
        .stock-badge {
            position: absolute;
            top: 10px;
            right: 10px;
            background-color: #27ae60;
            color: white;
            font-size: 12px;
            padding: 5px 10px;
            border-radius: 20px;
            font-weight: 500;
        }
        
        .stock-low {
            background-color: #e74c3c;
        }
        
        .product-info {
            padding: 20px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }
        
        .product-category {
            color: #8B572A;
            font-size: 12px;
            text-transform: uppercase;
            font-weight: 600;
            letter-spacing: 0.5px;
            margin-bottom: 5px;
        }
        
        .product-name {
            color: #5a4a3f;
            font-size: 18px;
            font-weight: 600;
            margin-bottom: 10px;
            line-height: 1.4;
        }
        
        .product-price {
            color: #8B572A;
            font-size: 22px;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .product-stock {
            color: #7a6a5f;
            font-size: 14px;
            margin-bottom: 15px;
        }
        
        .product-form {
            margin-top: auto;
        }
        
        .quantity-control {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 15px;
        }
        
        .quantity-input {
            width: 70px;
            padding: 10px;
            border: 1px solid #e0d6c9;
            border-radius: 6px;
            text-align: center;
            font-size: 16px;
            color: #5a4a3f;
            background-color: #f9f7f2;
        }
        
        .add-to-cart-btn {
            background-color: #8B572A;
            color: white;
            border: none;
            padding: 12px;
            border-radius: 6px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            width: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        
        .add-to-cart-btn:hover {
            background-color: #6b4220;
        }
        
        .add-to-cart-btn:disabled {
            background-color: #bdc3c7;
            cursor: not-allowed;
        }
        
        /* Mensagem quando não há produtos */
        .empty-message {
            grid-column: 1 / -1;
            text-align: center;
            padding: 60px 20px;
            background-color: white;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(139, 87, 42, 0.1);
        }
        
        .empty-icon {
            font-size: 60px;
            color: #e0d6c9;
            margin-bottom: 20px;
        }
        
        .empty-message h3 {
            color: #5a4a3f;
            margin-bottom: 10px;
        }
        
        .empty-message p {
            color: #7a6a5f;
            max-width: 400px;
            margin: 0 auto;
        }
        
        /* Paginação */
        .pagination {
            display: flex;
            justify-content: center;
            gap: 10px;
            margin-top: 30px;
        }
        
        .page-btn {
            padding: 10px 15px;
            border: 1px solid #e0d6c9;
            background-color: white;
            color: #5a4a3f;
            border-radius: 6px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 500;
        }
        
        .page-btn:hover {
            background-color: #f9f7f2;
            border-color: #8B572A;
        }
        
        .page-btn.active {
            background-color: #8B572A;
            color: white;
            border-color: #8B572A;
        }
        
        /* Footer */
        .footer {
            background-color: #5a4a3f;
            color: #f0e6d6;
            padding: 30px 20px;
            text-align: center;
            margin-top: 50px;
        }
        
        .footer p {
            font-size: 14px;
            opacity: 0.8;
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                gap: 15px;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .filters {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-box {
                max-width: 100%;
            }
            
            .products-grid {
                grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
            }
        }
        
        @media (max-width: 480px) {
            .products-grid {
                grid-template-columns: 1fr;
            }
            
            .container {
                padding: 0 15px;
            }
            
            .page-header h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

    <!-- Header -->
    <header class="header">
        <div class="nav-container">
            <a href="${pageContext.request.contextPath}/home_cliente.jsp"class="logo">
                <i class="fa-solid fa-shop"></i>
                    <span class="logo-text">Biblioteca Online</span>
            </a>
            
            <div class="nav-actions">
                <span class="user-info">
                    <i class="fa-solid fa-user"></i> Olá, <%= usuario %>
                </span>
               <a href="${pageContext.request.contextPath}/carrinho" class="nav-icon" style="position:relative;">
                    <i class="fa-solid fa-cart-shopping"></i>
                    <span class="cart-count" style="position:absolute; top:-8px; right:-8px; background:#e74c3c; color:white; font-size:12px; width:18px; height:18px; border-radius:50%; display:inline-flex; align-items:center; justify-content:center;"><%= cartCount %></span>
                </a>
                <a href="${pageContext.request.contextPath}/logout" class="nav-icon">
                    <i class="fa-solid fa-right-from-bracket"></i>
                </a>
            </div>
        </div>
    </header>

    <!-- Conteúdo principal -->
    <div class="container">
        
        <div class="page-header">
            <h2>Catálogo de Livros</h2>
            <div class="welcome-message">
                <i class="fa-solid fa-star"></i> Encontre os melhores produtos com os melhores preços!
            </div>
        </div>
        
        <!-- Filtros -->
        <div class="filters">
            <div class="filter-group">
                <label for="categoria">Categoria:</label>
                <select id="categoria" class="filter-select">
                    <option value="">Todas as categorias</option>
                    <option value="Ficção">Ficção</option>
                    <option value="Ciência">Ciência</option>
                    <option value="História">História</option>
                    <option value="Romance">Romance</option>
                    <option value="Fantasia">Fantasia</option>
                    <option value="Não-Ficção">Não-Ficção</option>
                    <option value="Infantojuvenil">Infantojuvenil</option>
                </select>
            </div>
            
            <div class="filter-group">
                <label for="ordenar">Ordenar por:</label>
                <select id="ordenar" class="filter-select">
                    <option value="preco_asc">Menor preço</option>
                    <option value="preco_desc">Maior preço</option>
                    <option value="nome">Nome A-Z</option>
                    <option value="estoque">Maior estoque</option>
                </select>
            </div>
            
            <div class="search-box">
                <input type="text" class="search-input" placeholder="Buscar produtos...">
            </div>
        </div>
        
        <!-- Grid de produtos -->
        <div class="products-grid">
            <%
                List<Produto> lista = (List<Produto>) request.getAttribute("produtos");
                if (lista != null && !lista.isEmpty()) {
                    for (Produto p : lista) {
                        String estoqueClass = p.getEstoque() > 10 ? "" : "stock-low";
            %>
            <div class="product-card">
                <div class="product-image">
                        <% 
                            String capa = p.getImagem();
                            String pdf = p.getArquivoPdf();
                            boolean hasPdfAccess = false;
                            if (capa != null && !capa.isEmpty()) { %>
                                <img src="${pageContext.request.contextPath}/uploads/<%= capa %>" alt="<%= p.getNome() %>">
                        <%  } else { %>
                                <i class="fa-solid fa-image" style="font-size: 48px; color: #8B572A;"></i>
                        <%  }
                            if (pdf != null && pdf.toLowerCase().endsWith(".pdf")) {
                                try {
                                    Integer idUsuario = (Integer) session.getAttribute("idUsuario");
                                    if (idUsuario != null) {
                                        java.sql.Connection __con = util.Conexao.getConnection();
                                        PreparedStatement __ps = __con.prepareStatement(
                                            "SELECT COUNT(*) AS total FROM item_pedido i JOIN pedido pe ON i.id_pedido=pe.id_pedido WHERE pe.id_usuario=? AND pe.estado='pago' AND i.id_produto=?");
                                        __ps.setInt(1, idUsuario);
                                        __ps.setInt(2, p.getIdProduto());
                                        ResultSet __rs = __ps.executeQuery();
                                        if (__rs.next()) hasPdfAccess = __rs.getInt("total") > 0;
                                        __rs.close(); __ps.close(); __con.close();
                                    }
                                } catch (Exception __e) {
                                    // ignore
                                }
                                if (hasPdfAccess) {
                        %>
                                    <div style="margin-top:8px; text-align:center;">
                                        <a href="${pageContext.request.contextPath}/uploads/<%= pdf %>" target="_blank" class="btn btn-primary">
                                            <i class="fa-solid fa-eye"></i> Ler online / Baixar PDF
                                        </a>
                                    </div>
                        <%      } else { %>
                                    <div style="margin-top:8px; text-align:center; color:#777;">
                                        Disponível para leitura após finalizar a compra
                                    </div>
                        <%      }
                            }
                        %>
                        <div class="stock-badge <%= estoqueClass %>">
                            <i class="fa-solid fa-box"></i> <%= p.getQuantidade() %> em estoque
                        </div>
                    </div>
                
                <div class="product-info">
                    <div class="product-category"><%= p.getCategoria() %></div>
                    <h3 class="product-name"><%= p.getNome() %></h3>
                    
                    <div class="product-price"> <%= String.format("%.2f", p.getPreco()).replace(".", ",") %> KZ</div>
                    <div style="margin-bottom:8px; color:#7a6a5f;">Autor: <strong><%= (p.getAutor()!=null && !p.getAutor().isEmpty())?p.getAutor():"-" %></strong></div>

                    <% if (tipo == null || !"admin".equalsIgnoreCase(tipo)) { %>
                    <form class="product-form" action="${pageContext.request.contextPath}/carrinho/adicionar" method="post">
                        <input type="hidden" name="id_usuario" value="<%= session.getAttribute("idUsuario") %>">
                        <input type="hidden" name="id_produto" value="<%= p.getIdProduto() %>">

                        <div class="quantity-control">
                            <label for="quantidade_<%= p.getIdProduto() %>">Quantidade:</label>
                            <input type="number" 
                                   name="quantidade" 
                                   id="quantidade_<%= p.getIdProduto() %>" 
                                   value="1" 
                                   min="1" 
                                   max="<%= p.getQuantidade() %>" 
                                   class="quantity-input">
                        </div>

                        <button type="submit" class="add-to-cart-btn" <%= p.getQuantidade() == 0 ? "disabled" : "" %>>
                            <i class="fa-solid fa-cart-plus"></i>
                            <%= p.getQuantidade() == 0 ? "INDISPONÍVEL" : "Adicionar ao Carrinho" %>
                        </button>
                    </form>
                    <% } else { %>
                        <div style="color:#777; font-style:italic; margin-top:8px;">Ação de solicitar indisponível para admin</div>
                    <% } %>
                </div>
            </div>
            <%      }
                } else { 
            %>
            <div class="empty-message">
                <div class="empty-icon">
                    <i class="fa-solid fa-box-open"></i>
                </div>
                <h3>Nenhum produto encontrado</h3>
                <p>No momento não há produtos disponíveis para exibição.</p>
            </div>
            <% } %>
        </div>
        
        <!-- Paginação (exemplo) -->
        <div class="pagination">
            <button class="page-btn active">1</button>
            <button class="page-btn">2</button>
            <button class="page-btn">3</button>
            <button class="page-btn">4</button>
            <button class="page-btn">5</button>
        </div>
        
    </div>
    
    <!-- Footer -->
    <footer class="footer">
        <p>&copy; 2026 Biblioteca Online. Todos os direitos reservados.</p>
    </footer>

</body>
</html>