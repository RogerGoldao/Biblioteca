<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Produto" %>

<%
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");

    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<Produto> lista = (List<Produto>) request.getAttribute("produtos");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Catálogo de Livros | Biblioteca Online</title>
    
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="assets/css/style.css">
    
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
            background-color: #6B4C3B; /* castanho */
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

        .btn-novo {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #6B4C3B;
            color: white;
            padding: 12px 24px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-novo:hover {
            background: #5a3d2e;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(107, 76, 59, 0.3);
        }

        /* Tabela de produtos */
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

        /* Colunas específicas */
        .id-cell {
            font-weight: 700;
            color: #1C1C1C;
            background-color: #f5f5f5;
            text-align: center;
        }

        .price-cell {
            color: #27ae60;
            font-weight: 700;
            font-size: 16px;
        }

        /* Badge de estoque */
        .estoque-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            min-width: 80px;
            text-align: center;
        }

        .estoque-alto {
            background-color: #d5f4e6;
            color: #27ae60;
            border: 1px solid #a3e4c4;
        }

        .estoque-medio {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        .estoque-baixo {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Imagem do produto */
        .product-img {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: 6px;
            border: 2px solid #e0e0e0;
            transition: transform 0.3s ease;
        }

        .product-img:hover {
            transform: scale(1.8);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
            z-index: 10;
            position: relative;
        }

        .no-image {
            display: inline-block;
            padding: 8px 12px;
            background-color: #f5f5f5;
            color: #7f7f7f;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        /* Formulário de quantidade */
        .quantity-form {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quantity-input {
            width: 70px;
            padding: 8px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            text-align: center;
            font-size: 14px;
            color: #2C2C2C;
            background-color: #f9f9f9;
            transition: all 0.3s ease;
        }

        .quantity-input:focus {
            outline: none;
            border-color: #6B4C3B;
            box-shadow: 0 0 0 2px rgba(107, 76, 59, 0.2);
            background-color: white;
        }

        .add-btn {
            background-color: #6B4C3B;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .add-btn:hover {
            background-color: #5a3d2e;
        }

        .add-btn:disabled {
            background-color: #bdc3c7;
            cursor: not-allowed;
        }

        /* Botões de ação */
        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .btn-edit {
            background-color: #3498db;
            color: white;
            padding: 8px 16px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
        }

        .btn-edit:hover {
            background-color: #2980b9;
        }

        .btn-delete {
            background-color: #e74c3c;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 13px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
        }

        .btn-delete:hover {
            background-color: #c0392b;
        }

        /* Mensagem quando não há produtos */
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

        /* Responsividade */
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
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            table {
                min-width: 700px;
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
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn-edit, .btn-delete {
                width: 100%;
                justify-content: center;
            }
        }
    </style>

    <style>
        :root{ --brand-dark: #8B572A; --brand-dark-2: #A0522D; --brand-accent:#f0c674; }
        .sidebar{ background: linear-gradient(135deg,var(--brand-dark),var(--brand-dark-2)) !important; }
        .sidebar h2 i{ color: var(--brand-accent) !important; }
        .sidebar a:hover, .sidebar a.active{ background-color: rgba(0,0,0,0.12) !important; }
        .header h2 i, .user-info i, th i, .page-header h1 i{ color: var(--brand-dark) !important; }
        .btn-novo{ background: var(--brand-dark) !important; }
        .btn-novo:hover{ background: #6b4220 !important; }
        th { border-bottom-color: var(--brand-dark) !important; }
    </style>
</head>
<body>

    <!-- Sidebar -->
  <!-- Sidebar -->
    <div class="sidebar">
        <h2><i class="fa-solid fa-book"></i> Biblioteca Online</h2>
        
        <a href="${pageContext.request.contextPath}/home.jsp">
            <i class="fa-solid fa-home"></i>
            <span>Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/produto/listar"  class="active">
            <i class="fa-solid fa-book"></i>
            <span>Livros</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/usuario/listar">
            <i class="fa-solid fa-users"></i>
            <span>Usuários</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/admin/pedidos">
            <i class="fa-solid fa-book-reader"></i>
            <span>Empréstimos</span>
        </a>
            
         <a href="${pageContext.request.contextPath}/carrinhoAdmin">
            <i class="fa-solid fa-cart-shopping card-icon"></i>
            <span>Carrinho</span>
        </a>
        
              
        <a href="${pageContext.request.contextPath}/logout">
            <i class="fa-solid fa-cog"></i>
            <span>sair</span>
        </a>
    </div>

    <!-- Header -->
    <div class="header">
        <h2><i class="fa-solid fa-book-open"></i> Catálogo de Livros</h2>
        
        <div class="header-right">
            <div class="user-info">
                <i class="fa-solid fa-user"></i>
                <span><%= usuario %> (<%= tipo %>)</span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                <i class="fa-solid fa-sign-out-alt"></i> Sair
            </a>
        </div>
    </div>

    <!-- Conteúdo principal -->
    <div class="main-content">
        
        <div class="page-header">
            <h1><i class="fa-solid fa-book"></i> Gestão de Livros</h1>
            <a href="${pageContext.request.contextPath}/produto_cadastrar.jsp" class="btn-novo">
                <i class="fa-solid fa-plus"></i> Novo Livro
            </a>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th><i class="fa-solid fa-hashtag"></i> #</th>
                        <th><i class="fa-solid fa-tag"></i> Nome</th>
                        <th><i class="fa-solid fa-user"></i> Autor</th>
                        <th><i class="fa-solid fa-user"></i> Categoria</th>
                        <th><i class="fa-solid fa-dollar-sign"></i> Preço</th>
                        <th><i class="fa-solid fa-book-open-reader"></i> Disponibilidade</th>
                        <th><i class="fa-solid fa-image"></i> Imagem</th>
                        <th><i class="fa-solid fa-cart-plus"></i> SOLICITAR</th>
                        <th><i class="fa-solid fa-gear"></i> Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (lista != null && !lista.isEmpty()) {
                            for (Produto p : lista) {
                                        String estoqueClass = "estoque-alto";
                                        if (p.getQuantidade() <= 5) {
                                            estoqueClass = "estoque-baixo";
                                        } else if (p.getQuantidade() <= 10) {
                                            estoqueClass = "estoque-medio";
                                        }
                    %>
                    <tr>
                        <td class="id-cell">#<%= p.getIdProduto() %></td>
                        <td><strong><%= p.getNome() %></strong></td>
                        <td><%= (p.getAutor() != null && !p.getAutor().isEmpty()) ? p.getAutor() : "-" %></td>
                        <td><%= p.getCategoria() %></td>
                        <td class="price-cell"> <%= String.format("%.2f", p.getPreco()).replace(".", ",") %> KZ</td>
                        <td>
                            <span class="estoque-badge <%= estoqueClass %>">
                                <%= p.getQuantidade() %>
                            </span>
                        </td>
                        <td>
                            <% if (p.getImagem() != null && !p.getImagem().isEmpty()) { %>
                                <a href="${pageContext.request.contextPath}/uploads/<%= p.getImagem() %>" target="_blank" rel="noopener">
                                    <img src="${pageContext.request.contextPath}/uploads/<%= p.getImagem() %>" 
                                         class="product-img"
                                         alt="<%= p.getNome() %>">
                                </a>
                            <% } else { %>
                                <span class="no-image">
                                    <i class="fa-solid fa-image"></i> N/A
                                </span>
                            <% } %>
                            <% if (p.getArquivoPdf() != null && !p.getArquivoPdf().isEmpty()) { %>
                                <div style="margin-top:6px;">
                                    <a href="${pageContext.request.contextPath}/uploads/<%= p.getArquivoPdf() %>" target="_blank" class="pdf-link">
                                        <i class="fa-solid fa-file-pdf"></i> PDF
                                    </a>
                                </div>
                            <% } %>
                        </td>
                        <td>
                            <% if (tipo == null || !"admin".equalsIgnoreCase(tipo)) { %>
                                <form class="quantity-form" action="${pageContext.request.contextPath}/carrinho/adicionar" method="post">
                                    <input type="hidden" name="id_usuario" value="<%= session.getAttribute("idUsuario") %>">
                                    <input type="hidden" name="id_produto" value="<%= p.getIdProduto() %>">
                                    <input type="number" 
                                           name="quantidade" 
                                           value="1" 
                                           min="1" 
                                           max="<%= p.getQuantidade() %>" 
                                           class="quantity-input">
                                        <button type="submit" class="add-btn" <%= p.getQuantidade() == 0 ? "disabled" : "" %>>
                                            <i class="fa-solid fa-book-journal-whills"></i> Solicitar
                                        </button>
                                </form>
                            <% } else { %>
                                <span style="color:#777; font-style:italic;">Ação de solicitação indisponível para admin</span>
                            <% } %>
                        </td>
                        <td>
                            <div class="action-buttons">
                                <a href="${pageContext.request.contextPath}/produto/editar?id=<%= p.getIdProduto() %>" 
                                   class="btn-edit">
                                    <i class="fa-solid fa-edit"></i> Editar
                                </a>
                                  <form action="${pageContext.request.contextPath}/produto/apagar" 
                                      method="post" 
                                      onsubmit="return confirm('Tem certeza que deseja apagar este livro?');"
                                      style="display: inline;">
                                    <input type="hidden" name="id_produto" value="<%= p.getIdProduto() %>">
                                    <button type="submit" class="btn-delete">
                                        <i class="fa-solid fa-trash"></i> Apagar
                                    </button>
                                </form>
                            </div>
                        </td>
                    </tr>
                    <%      }
                        } else { 
                    %>
                    <tr>
                        <td colspan="9" class="empty-message">
                                    <div class="empty-icon">
                                        <i class="fa-solid fa-book-open"></i>
                                    </div>
                                    <h3>Nenhum livro encontrado</h3>
                                    <p>Clique em "Novo Livro" para adicionar ao acervo.</p>
                                </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
    </div>

</body>
</html>