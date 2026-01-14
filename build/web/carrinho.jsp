<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.*, java.sql.*" %>

<%
    Integer idUsuario = (Integer) session.getAttribute("idUsuario");
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");
    
    if (idUsuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int cartCount = 0;
    try {
        java.sql.Connection _con = util.Conexao.getConnection();
        PreparedStatement _ps = _con.prepareStatement("SELECT COALESCE(SUM(quantidade),0) AS total FROM carrinho WHERE id_usuario = ?");
        _ps.setInt(1, idUsuario);
        ResultSet _rs = _ps.executeQuery();
        if (_rs.next()) cartCount = _rs.getInt("total");
        _rs.close(); _ps.close(); _con.close();
    } catch (Exception _e) {
        // ignore, cartCount stays 0
    }

    List<Produto> produtos = (List<Produto>) request.getAttribute("produtos");
    List<Carrinho> carrinho = (List<Carrinho>) request.getAttribute("carrinho");
    double total = 0;
    
    if (carrinho != null) {
        for (Carrinho c : carrinho) {
            total += c.getProduto().getPreco() * c.getQuantidade();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Empréstimos | Biblioteca Online</title>
    
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    
    <style>
        /* Reset e base */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Arial, sans-serif;
        }

        body {
            background-color: #f5f5f5;
            color: #2C2C2C;
            line-height: 1.6;
            min-height: 100vh;
        }

        /* Sidebar (só para admin) */
        <% if ("admin".equals(tipo)) { %>
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            width: 220px;
            height: 100%;
            background-color: #1C1C1C;
            color: #fff;
            padding-top: 30px;
            z-index: 1000;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 22px;
            color: #fff;
            padding: 0 20px;
        }

        .sidebar h2 i {
            color: #6B4C3B;
            margin-right: 10px;
        }

        .sidebar a {
            display: flex;
            align-items: center;
            color: #fff;
            padding: 12px 20px;
            text-decoration: none;
            margin-bottom: 5px;
            border-radius: 5px;
            transition: background 0.3s;
        }

        .sidebar a:hover {
            background-color: #6B4C3B;
        }

        .sidebar a i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }

        .sidebar a.active {
            background-color: #6B4C3B;
        }
        <% } %>

        /* Header */
        .header {
            <% if ("admin".equals(tipo)) { %>
            margin-left: 220px;
            width: calc(100% - 220px);
            <% } else { %>
            margin-left: 0;
            width: 100%;
            <% } %>
            background-color: #fff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #ddd;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
            position: fixed;
            z-index: 100;
        }

        .header h2 {
            color: #2C2C2C;
            font-size: 24px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .header h2 i {
            color: #6B4C3B;
        }

        .header-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 8px 15px;
            background-color: #f5f5f5;
            border-radius: 20px;
            color: #2C2C2C;
            font-weight: 500;
        }

        .user-info i {
            color: #6B4C3B;
            font-size: 18px;
        }

        .nav-links {
            display: flex;
            gap: 15px;
            align-items: center;
        }

        .nav-link {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #2C2C2C;
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 6px;
            transition: all 0.3s;
        }

        .nav-link:hover {
            background-color: #f5f5f5;
            color: #6B4C3B;
        }

        .logout-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: background 0.3s;
            font-weight: 500;
        }

        .logout-btn:hover {
            background-color: #c0392b;
        }

        /* Main content */
        .main-content {
            <% if ("admin".equals(tipo)) { %>
            margin-left: 220px;
            <% } else { %>
            margin-left: 0;
            <% } %>
            padding: 100px 30px 30px 30px;
            min-height: 100vh;
            max-width: 1200px;
            margin: 0 auto;
        }

        /* Page header */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .page-header h1 {
            color: #2C2C2C;
            font-size: 28px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .page-header h1 i {
            color: #6B4C3B;
        }

        .continue-shopping {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background-color: #f5f5f5;
            color: #2C2C2C;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
        }

        .continue-shopping:hover {
            background-color: #e0e0e0;
            transform: translateY(-2px);
        }

        /* Add product form */
        .add-product-form {
            background: white;
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }

        .form-row {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .form-group {
            flex: 1;
            min-width: 200px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2C2C2C;
            font-size: 14px;
        }

        .form-select, .form-input {
            width: 100%;
            padding: 10px 15px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 14px;
            color: #2C2C2C;
            background-color: #f9f9f9;
            transition: all 0.3s;
        }

        .form-select:focus, .form-input:focus {
            outline: none;
            border-color: #6B4C3B;
            box-shadow: 0 0 0 2px rgba(107, 76, 59, 0.1);
            background-color: white;
        }

        .form-input.quantity {
            width: 80px;
        }

        .add-btn {
            background-color: #6B4C3B;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
            align-self: flex-end;
        }

        .add-btn:hover {
            background-color: #5a3d2e;
            transform: translateY(-2px);
        }

        /* Cart container */
        .cart-container {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            margin-bottom: 30px;
        }

        /* Empty cart */
        .empty-cart {
            text-align: center;
            padding: 60px 20px;
            color: #7f7f7f;
        }

        .empty-icon {
            font-size: 80px;
            margin-bottom: 20px;
            color: #ddd;
        }

        .empty-cart h3 {
            color: #2C2C2C;
            margin-bottom: 10px;
            font-size: 22px;
        }

        .empty-cart p {
            margin-bottom: 25px;
            color: #7f7f7f;
        }

        /* Cart table */
        .cart-table {
            width: 100%;
            border-collapse: collapse;
        }

        .cart-table th {
            background-color: #1C1C1C;
            color: white;
            padding: 18px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 3px solid #6B4C3B;
        }

        .cart-table th i {
            margin-right: 8px;
            color: #6B4C3B;
        }

        .cart-table td {
            padding: 20px;
            border-bottom: 1px solid #eee;
            color: #2C2C2C;
            vertical-align: middle;
        }

        .cart-table tr {
            transition: background 0.3s ease;
        }

        .cart-table tr:hover {
            background-color: #f9f9f9;
        }

        .cart-table tr:last-child td {
            border-bottom: none;
        }

        /* Product cell */
        .product-cell {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .product-img {
            width: 70px;
            height: 70px;
            object-fit: cover;
            border-radius: 8px;
            border: 2px solid #e0e0e0;
        }

        .product-info h4 {
            color: #2C2C2C;
            margin-bottom: 5px;
            font-size: 16px;
        }

        .product-info .category {
            color: #7f7f7f;
            font-size: 13px;
        }

        /* Price cells */
        .price-cell {
            color: #27ae60;
            font-weight: 700;
            font-size: 16px;
        }

        /* Quantity form */
        .quantity-form {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quantity-input {
            width: 70px;
            padding: 8px 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            text-align: center;
            font-size: 14px;
            color: #2C2C2C;
            background-color: #f9f9f9;
            transition: all 0.3s;
        }

        .quantity-input:focus {
            outline: none;
            border-color: #6B4C3B;
            box-shadow: 0 0 0 2px rgba(107, 76, 59, 0.1);
            background-color: white;
        }

        .update-btn {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .update-btn:hover {
            background-color: #2980b9;
        }

        /* Remove button */
        .remove-form {
            display: inline;
        }

        .remove-btn {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .remove-btn:hover {
            background-color: #c0392b;
        }

        /* Total row */
        .total-row {
            background-color: #f9f9f9;
        }

        .total-row td {
            font-weight: 700;
            font-size: 17px;
            color: #2C2C2C;
            border-top: 2px solid #6B4C3B;
        }

        .total-row .price-cell {
            font-size: 20px;
            color: #6B4C3B;
        }

        /* Checkout section */
        .checkout-section {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            margin-top: 30px;
        }

        .checkout-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 2px solid #6B4C3B;
        }

        .checkout-header h3 {
            color: #2C2C2C;
            font-size: 22px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .checkout-header i {
            color: #6B4C3B;
        }

        .total-summary {
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 25px;
        }

        .total-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
            font-size: 15px;
            color: #2C2C2C;
        }

        .total-item.final {
            font-size: 18px;
            font-weight: 700;
            color: #6B4C3B;
            border-top: 1px solid #ddd;
            padding-top: 15px;
            margin-top: 15px;
        }

        .checkout-form {
            margin-top: 25px;
        }

        .payment-methods {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-bottom: 25px;
        }

        .payment-method {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 15px;
            background-color: #f5f5f5;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .payment-method:hover {
            background-color: #e0e0e0;
        }

        .payment-method input[type="radio"] {
            display: none;
        }

        .payment-method input[type="radio"]:checked + .payment-label {
            background-color: #6B4C3B;
            color: white;
        }

        .payment-label {
            display: flex;
            align-items: center;
            gap: 10px;
            width: 100%;
            cursor: pointer;
            font-weight: 500;
        }

        .payment-label i {
            font-size: 18px;
        }

        .checkout-btn {
            width: 100%;
            background-color: #27ae60;
            color: white;
            border: none;
            padding: 16px;
            border-radius: 8px;
            font-size: 17px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .checkout-btn:hover {
            background-color: #219653;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(39, 174, 96, 0.3);
        }

        .checkout-btn:disabled {
            background-color: #bdc3c7;
            cursor: not-allowed;
            transform: none;
            box-shadow: none;
        }

        /* Responsive */
        @media (max-width: 768px) {
            <% if ("admin".equals(tipo)) { %>
            .sidebar {
                width: 60px;
                padding-top: 20px;
            }
            
            .sidebar h2 {
                display: none;
            }
            
            .sidebar a span {
                display: none;
            }
            
            .sidebar a {
                justify-content: center;
                padding: 15px;
            }
            
            .sidebar a i {
                margin-right: 0;
                font-size: 18px;
            }
            
            .header {
                margin-left: 60px;
                width: calc(100% - 60px);
                padding: 15px;
            }
            
            .main-content {
                margin-left: 60px;
                padding: 90px 15px 15px 15px;
            }
            <% } else { %>
            .header {
                padding: 15px;
            }
            
            .main-content {
                padding: 90px 15px 15px 15px;
            }
            <% } %>
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .form-row {
                flex-direction: column;
                align-items: stretch;
            }
            
            .form-group {
                min-width: 100%;
            }
            
            .add-btn {
                width: 100%;
                justify-content: center;
            }
            
            .cart-container {
                overflow-x: auto;
            }
            
            .cart-table {
                min-width: 700px;
            }
            
            .product-cell {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            
            .product-img {
                width: 50px;
                height: 50px;
            }
            
            .quantity-form {
                flex-direction: column;
                gap: 8px;
                align-items: flex-start;
            }
            
            .quantity-input {
                width: 100%;
            }
            
            .update-btn, .remove-btn {
                width: 100%;
                justify-content: center;
            }
            
            .payment-methods {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 480px) {
            .header-right {
                flex-direction: column;
                align-items: flex-end;
                gap: 10px;
            }
            
            .user-info {
                padding: 6px 12px;
                font-size: 14px;
            }
            
            .nav-links {
                flex-direction: column;
                align-items: flex-end;
                gap: 8px;
            }
            
            .page-header h1 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

    <!-- Sidebar (apenas para admin) -->
    <% if ("admin".equals(tipo)) { %>
    <div class="sidebar">
        <h2><i class="fa-solid fa-book"></i> Biblioteca Online</h2>
        
        <a href="${pageContext.request.contextPath}/home_cliente.jsp">
            <i class="fa-solid fa-home"></i>
            <span>Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/produto/listar_1">
            <i class="fa-solid fa-boxes-stacked"></i>
            <span>Produtos</span>
        </a>
        
                
        <a href="${pageContext.request.contextPath}/meus_pedidos">
            <i class="fa-solid fa-cart-shopping"></i>
            <span>Meus Pedidos</span>
        </a>
        
              
        <a href="${pageContext.request.contextPath}/logout">
            <i class="fa-solid fa-cog"></i>
            <span>sair</span>
        </a>
    </div>

    <% } %>

    <!-- Header -->
    <div class="header">
        <h2><i class="fa-solid fa-shopping-cart"></i> Carrinho de Compras</h2>
        
        <div class="header-right">
            <div class="user-info">
                <i class="fa-solid fa-user"></i>
                <span><%= usuario %> (<%= tipo %>)</span>
            </div>
            
            <div class="nav-links">
                <% if ("cliente".equals(tipo)) { %>
                <a href="${pageContext.request.contextPath}/home_cliente.jsp" class="nav-link">
                    <i class="fa-solid fa-home"></i> Home
                </a>
                <a href="${pageContext.request.contextPath}/produto/listar_1" class="nav-link">
                    <i class="fa-solid fa-box"></i> Produtos
                </a>
                <% } %>
                
                <a href="${pageContext.request.contextPath}/carrinho" class="nav-link" style="position:relative;">
                    <i class="fa-solid fa-cart-shopping"></i>
                    <span class="cart-count" style="position:absolute; top:-8px; right:-8px; background:#e74c3c; color:white; font-size:12px; width:18px; height:18px; border-radius:50%; display:inline-flex; align-items:center; justify-content:center;"><%= cartCount %></span>
                </a>

                <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                    <i class="fa-solid fa-sign-out-alt"></i> Sair
                </a>
            </div>
        </div>
    </div>

    <!-- Main content -->
    <div class="main-content">
        
        <div class="page-header">
            <h1><i class="fa-solid fa-cart-shopping"></i> Meu Carrinho</h1>
            <a href="${pageContext.request.contextPath}/produto/listar_1" class="continue-shopping">
                <i class="fa-solid fa-arrow-left"></i> Continuar Comprando
            </a>
        </div>
        
        <!-- Form para adicionar produto (apenas para admin) -->
        <% if ("admin".equals(tipo) && produtos != null && !produtos.isEmpty()) { %>
        <div class="add-product-form">
            <h3 style="color: #2C2C2C; margin-bottom: 20px; display: flex; align-items: center; gap: 10px;">
                <i class="fa-solid fa-plus"></i> Adicionar Livro ao Carrinho
            </h3>
            <form action="${pageContext.request.contextPath}/carrinho/adicionar" method="post">
                <div class="form-row">
                    <input type="hidden" name="id_usuario" value="<%= idUsuario %>">
                    
                    <div class="form-group">
                        <label class="form-label">Selecionar Livro</label>
                        <select name="id_produto" class="form-select" required>
                            <% for (Produto p : produtos) { %>
                                <option value="<%= p.getIdProduto() %>">
                                    <%= p.getNome() %> -  <%= String.format("%.2f", p.getPreco()).replace(".", ",") %> KZ
                                </option>
                            <% } %>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label">Quantidade</label>
                        <input type="number" name="quantidade" class="form-input quantity" value="1" min="1" required>
                    </div>
                    
                    <button type="submit" class="add-btn">
                        <i class="fa-solid fa-cart-plus"></i> Adicionar
                    </button>
                </div>
            </form>
        </div>
        <% } %>
        
        <!-- Carrinho -->
        <div class="cart-container">
            <%
                if (carrinho == null || carrinho.isEmpty()) {
            %>
            <div class="empty-cart">
                <div class="empty-icon">
                    <i class="fa-solid fa-cart-shopping"></i>
                </div>
                <h3>Seu carrinho está vazio</h3>
                <p>Adicione livros para começar a comprar!</p>
                <a href="${pageContext.request.contextPath}/produto/listar_1" class="continue-shopping" style="background-color: #6B4C3B; color: white;">
                    <i class="fa-solid fa-store"></i> Adicionar livros
                </a>
            </div>
            <%
                } else {
            %>
            <table class="cart-table">
                <thead>
                    <tr>
                        <th><i class="fa-solid fa-box"></i> Livro</th>
                        <th><i class="fa-solid fa-tag"></i> Preço</th>
                        <th><i class="fa-solid fa-hashtag"></i> Quantidade</th>
                        <th><i class="fa-solid fa-calculator"></i> Subtotal</th>
                        <th><i class="fa-solid fa-trash"></i> Remover</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        for (Carrinho c : carrinho) {
                            double subtotal = c.getProduto().getPreco() * c.getQuantidade();
                    %>
                    <tr>
                        <td>
                            <div class="product-cell">
                                <% if (c.getProduto().getImagem() != null && !c.getProduto().getImagem().isEmpty()) { %>
                                    <img src="${pageContext.request.contextPath}/uploads/<%= c.getProduto().getImagem().toLowerCase() %>" 
                                         class="product-img"
                                         alt="<%= c.getProduto().getNome() %>">
                                <% } else { %>
                                    <div style="width: 70px; height: 70px; background-color: #f5f5f5; border-radius: 8px; display: flex; align-items: center; justify-content: center;">
                                        <i class="fa-solid fa-image" style="color: #999;"></i>
                                    </div>
                                <% } %>
                                <div class="product-info">
                                    <h4><%= c.getProduto().getNome() %></h4>
                                    <div class="category"><%= c.getProduto().getCategoria() %></div>
                                </div>
                            </div>
                        </td>
                        
                        <td class="price-cell">
                             <%= String.format("%.2f", c.getProduto().getPreco()).replace(".", ",") %> KZ
                        </td>
                        
                        <td>
                            <form class="quantity-form" action="${pageContext.request.contextPath}/carrinho/atualizar" method="post">
                                <input type="hidden" name="id_carrinho" value="<%= c.getIdCarrinho() %>">
                                    <input type="number" 
                                        name="quantidade" 
                                        value="<%= c.getQuantidade() %>" 
                                        min="1" 
                                        max="<%= c.getProduto().getEstoque() + c.getQuantidade() %>"
                                        class="quantity-input">
                                <button type="submit" class="update-btn">
                                    <i class="fa-solid fa-sync-alt"></i> Atualizar
                                </button>
                            </form>
                        </td>
                        
                        <td class="price-cell">
                             <%= String.format("%.2f", subtotal).replace(".", ",") %> KZ
                        </td>
                        
                        <td>
                            <form class="remove-form" action="${pageContext.request.contextPath}/carrinho/remover" method="post">
                                <input type="hidden" name="id_carrinho" value="<%= c.getIdCarrinho() %>">
                                <button type="submit" class="remove-btn">
                                    <i class="fa-solid fa-trash"></i> Remover
                                </button>
                            </form>
                        </td>
                    </tr>
                    <% } %>
                    
                    <!-- Linha do total -->
                    <tr class="total-row">
                        <td colspan="3"><strong>TOTAL DO CARRINHO</strong></td>
                        <td colspan="2" class="price-cell">
                            <strong><%= String.format("%.2f", total).replace(".", ",") %> KZ</strong>
                        </td>
                    </tr>
                </tbody>
            </table>
            <% } %>
        </div>
        
        <!-- Checkout section (apenas se houver itens no carrinho) -->
        <% if (carrinho != null && !carrinho.isEmpty()) { %>
        <div class="checkout-section">
            <div class="checkout-header">
                <h3><i class="fa-solid fa-credit-card"></i> Finalizar Pedido</h3>
            </div>
            
            <div class="total-summary">
                <div class="total-item">
                    <span>Subtotal:</span>
                    <span><%= String.format("%.2f", total).replace(".", ",") %> KZ</span>
                </div>
                <div class="total-item">
                    <span>Frete:</span>
                    <span>0,00 KZ</span>
                </div>
                <div class="total-item">
                    <span>Descontos:</span>
                    <span>0,00 KZ</span>
                </div>
                <div class="total-item final">
                    <span>TOTAL:</span>
                    <span><%= String.format("%.2f", total).replace(".", ",") %> KZ</span>
                </div>
            </div>
            
            <form class="checkout-form" action="${pageContext.request.contextPath}/pedido/finalizar" method="post">
                <input type="hidden" name="id_usuario" value="<%= idUsuario %>">
                
                <h4 style="color: #2C2C2C; margin-bottom: 15px; font-size: 16px;">
                    <i class="fa-solid fa-money-bill-wave"></i> Método de Pagamento
                </h4>
                
                <div class="payment-methods">
                    <div class="payment-method">
                        <input type="radio" name="metodo_pagamento" id="transferencia" value="transferencia" required checked>
                        <label for="transferencia" class="payment-label">
                            <i class="fa-solid fa-university"></i>
                            <span>Transferência</span>
                        </label>
                    </div>
                    
                                                          
                    <div class="payment-method">
                        <input type="radio" name="metodo_pagamento" id="multibanco" value="express">
                        <label for="express" class="payment-label">
                            <i class="fa-solid fa-credit-card"></i>
                            <span>Express</span>
                        </label>
                    </div>
                    
                    <div class="payment-method">
                        <input type="radio" name="metodo_pagamento" id="cartao" value="pagamento_na_entrega">
                        <label for="pagamento_na_entrega" class="payment-label">
                            <i class="fa-solid fa-credit-card"></i>
                            <span>Pagamento Na Entrega</span>
                        </label>
                    </div>
                </div>
                
                <button type="submit" class="checkout-btn">
                    <i class="fa-solid fa-lock"></i> Finalizar Compra
                </button>
            </form>
        </div>
        <% } %>
        
    </div>

    <script>
        // Atualização automática da quantidade
        document.querySelectorAll('.quantity-input').forEach(input => {
            input.addEventListener('change', function() {
                // Validação do estoque
                const max = parseInt(this.getAttribute('max'));
                const value = parseInt(this.value);
                
                if (value > max) {
                    this.value = max;
                    alert('Quantidade não disponível em estoque. Máximo: ' + max);
                }
                
                if (value < 1) {
                    this.value = 1;
                }
            });
        });
        
        // Confirmação para remover item
        document.querySelectorAll('.remove-btn').forEach(button => {
            button.addEventListener('click', function(e) {
                if (!confirm('Tem certeza que deseja remover este item do carrinho?')) {
                    e.preventDefault();
                }
            });
        });
        
        // Validação do formulário de checkout
        document.querySelector('.checkout-form')?.addEventListener('submit', function(e) {
            const metodo = document.querySelector('input[name="metodo_pagamento"]:checked');
            
            if (!metodo) {
                e.preventDefault();
                alert('Por favor, selecione um método de pagamento.');
                return false;
            }
            
            // Mostrar loading
            const submitBtn = this.querySelector('.checkout-btn');
            const originalText = submitBtn.innerHTML;
            submitBtn.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i> Processando...';
            submitBtn.disabled = true;
            
            // Restaurar após 3 segundos (apenas para demo)
            setTimeout(() => {
                submitBtn.innerHTML = originalText;
                submitBtn.disabled = false;
            }, 3000);
        });
    </script>

</body>
</html>