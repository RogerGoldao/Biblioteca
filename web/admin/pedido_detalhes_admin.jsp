<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.ItemPedido, model.Pedido" %>

<%
    List<ItemPedido> itens = (List<ItemPedido>) request.getAttribute("itens");
    Pedido pedido = (Pedido) request.getAttribute("pedido");
    
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");
    
    if (usuario == null || !"admin".equals(tipo)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    double total = 0;
    if (itens != null) {
        for (ItemPedido item : itens) {
            total += item.getSubtotal();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Detalhes do Empréstimo | Biblioteca Online</title>
    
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

        /* Sidebar */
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

        /* Header */
        .header {
            margin-left: 220px;
            background-color: #fff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #ddd;
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
            position: fixed;
            width: calc(100% - 220px);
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
            margin-left: 220px;
            padding: 100px 30px 30px 30px;
            min-height: 100vh;
        }

        /* Back button */
        .back-section {
            margin-bottom: 30px;
        }

        .back-btn {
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

        .back-btn:hover {
            background-color: #e0e0e0;
            transform: translateY(-2px);
        }

        .back-btn i {
            color: #6B4C3B;
        }

        /* Order info card */
        .order-info-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            border-left: 5px solid #6B4C3B;
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 25px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .order-title {
            color: #2C2C2C;
            font-size: 24px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .order-title i {
            color: #6B4C3B;
        }

        .order-id {
            font-size: 28px;
            font-weight: 700;
            color: #6B4C3B;
        }

        .order-details-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }

        .order-detail-item {
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 8px;
        }

        .order-detail-label {
            font-size: 13px;
            color: #7f7f7f;
            margin-bottom: 5px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .order-detail-label i {
            color: #6B4C3B;
            width: 16px;
        }

        .order-detail-value {
            font-size: 16px;
            font-weight: 600;
            color: #2C2C2C;
        }

        /* Status badge */
        .status-badge-large {
            display: inline-block;
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            text-align: center;
            min-width: 120px;
        }

        .status-pendente {
            background-color: #fff3cd;
            color: #856404;
            border: 2px solid #ffeaa7;
        }

        .status-pago {
            background-color: #d5f4e6;
            color: #27ae60;
            border: 2px solid #a3e4c4;
        }

        .status-enviado {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 2px solid #bee5eb;
        }

        .status-entregue {
            background-color: #d4edda;
            color: #155724;
            border: 2px solid #c3e6cb;
        }

        .status-cancelado {
            background-color: #f8d7da;
            color: #721c24;
            border: 2px solid #f5c6cb;
        }

        /* Table container */
        .table-container {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            margin-top: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background-color: #1C1C1C;
            color: white;
            padding: 16px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            border-bottom: 3px solid #6B4C3B;
        }

        th i {
            margin-right: 8px;
            color: #6B4C3B;
        }

        td {
            padding: 16px;
            border-bottom: 1px solid #eee;
            color: #2C2C2C;
            vertical-align: middle;
        }

        tr {
            transition: background 0.3s ease;
        }

        tr:hover {
            background-color: #f9f9f9;
        }

        tr:last-child td {
            border-bottom: none;
        }

        /* Product image */
        .product-img-small {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
            border: 2px solid #e0e0e0;
        }

        .no-image {
            width: 60px;
            height: 60px;
            background-color: #f5f5f5;
            border-radius: 6px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #999;
            font-size: 12px;
        }

        /* Price cells */
        .price-cell {
            color: #27ae60;
            font-weight: 700;
        }

        /* Total row */
        .total-row {
            background-color: #f9f9f9;
        }

        .total-row td {
            font-weight: 700;
            font-size: 16px;
            color: #2C2C2C;
            border-top: 2px solid #6B4C3B;
        }

        .total-row .price-cell {
            font-size: 18px;
            color: #6B4C3B;
        }

        /* Empty message */
        .empty-message {
            text-align: center;
            padding: 60px 20px;
            color: #7f7f7f;
        }

        .empty-icon {
            font-size: 60px;
            margin-bottom: 20px;
            color: #ddd;
        }

        .empty-message h3 {
            color: #2C2C2C;
            margin-bottom: 10px;
        }

        /* Responsive */
        @media (max-width: 768px) {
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
            
            .order-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .order-details-grid {
                grid-template-columns: 1fr;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            table {
                min-width: 600px;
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
            
            .order-info-card {
                padding: 20px;
            }
            
            .order-title {
                font-size: 20px;
            }
            
            .order-id {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
       <div class="sidebar">
           <h2><i class="fa-solid fa-book"></i> Biblioteca Online</h2>
        
        <a href="${pageContext.request.contextPath}/home.jsp">
            <i class="fa-solid fa-home"></i>
            <span>Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/produto/listar">
            <i class="fa-solid fa-boxes-stacked"></i>
            <span>Livros</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/usuario/listar" class="active">
            <i class="fa-solid fa-users"></i>
            <span>Usuários</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/admin/pedidos">
            <i class="fa-solid fa-book-reader"></i>
            <span>Empréstimos</span>
        </a>
        
              
        <a href="${pageContext.request.contextPath}/logout">
            <i class="fa-solid fa-cog"></i>
            <span>sair</span>
        </a>
    </div>

 

    <!-- Header -->
    <div class="header">
        <h2><i class="fa-solid fa-file-invoice"></i> Detalhes do Pedido</h2>
        
        <div class="header-right">
            <div class="user-info">
                <i class="fa-solid fa-user-shield"></i>
                <span><%= usuario %> (Admin)</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                <i class="fa-solid fa-sign-out-alt"></i> Sair
            </a>
        </div>
    </div>

    <!-- Main content -->
    <div class="main-content">
        
        <div class="back-section">
            <a href="${pageContext.request.contextPath}/admin/pedidos" class="back-btn">
                <i class="fa-solid fa-arrow-left"></i> Voltar à lista de pedidos
            </a>
        </div>
        
        <!-- Informações do pedido -->

        <!-- Tabela de itens do pedido -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th><i class="fa-solid fa-box"></i> Produto</th>
                        <th><i class="fa-solid fa-tags"></i> Categoria</th>
                        <th><i class="fa-solid fa-image"></i> Imagem</th>
                        <th><i class="fa-solid fa-hashtag"></i> Quantidade</th>
                        <th><i class="fa-solid fa-tag"></i> Preço Unitário</th>
                        <th><i class="fa-solid fa-calculator"></i> Subtotal</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (itens != null && !itens.isEmpty()) {
                            for (ItemPedido item : itens) {
                    %>
                    <tr>
                        <td>
                            <strong><%= item.getProduto().getNome() %></strong><br>
                            <small style="color: #666; font-size: 12px;">
                                ID: <%= item.getProduto().getIdProduto() %>
                            </small>
                        </td>
                        <td><%= item.getProduto().getCategoria() %></td>
                        <td>
                            <% if (item.getProduto().getImagem() != null && !item.getProduto().getImagem().isEmpty()) { %>
                                <img src="../uploads/<%= item.getProduto().getImagem().toLowerCase() %>" 
                                     class="product-img-small"
                                     alt="<%= item.getProduto().getNome() %>">
                            <% } else { %>
                                <div class="no-image">
                                    <i class="fa-solid fa-image"></i>
                                </div>
                            <% } %>
                        </td>
                        <td><%= item.getQuantidade() %></td>
                        <td class="price-cell">R$ <%= String.format("%.2f", item.getPrecoUnit()).replace(".", ",") %></td>
                        <td class="price-cell">R$ <%= String.format("%.2f", item.getSubtotal()).replace(".", ",") %></td>
                    </tr>
                    <%      }
                        } else { 
                    %>
                    <tr>
                        <td colspan="6" class="empty-message">
                            <div class="empty-icon">
                                <i class="fa-solid fa-shopping-basket"></i>
                            </div>
                            <h3>Nenhum item encontrado</h3>
                            <p>Este pedido não contém itens.</p>
                        </td>
                    </tr>
                    <% } %>
                    
                    <!-- Linha do total -->
                    <tr class="total-row">
                        <td colspan="5"><strong>TOTAL DO PEDIDO</strong></td>
                        <td class="price-cell">
                            <strong>R$ <%= String.format("%.2f", total).replace(".", ",") %></strong>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
        
    </div>

</body>
</html>