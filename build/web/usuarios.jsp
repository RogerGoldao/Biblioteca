<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Usuario" %>

<%
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");
    
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<Usuario> lista = (List<Usuario>) request.getAttribute("usuarios");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Gestão de Usuários | Biblioteca Online</title>
    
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

        .btn-novo {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background-color: #6B4C3B;
            color: white;
            padding: 12px 24px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-novo:hover {
            background-color: #5a3d2e;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(107, 76, 59, 0.3);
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

        /* Column specific */
        .id-cell {
            font-weight: 700;
            color: #1C1C1C;
            background-color: #f5f5f5;
            text-align: center;
        }

        /* Custom styles */
    </style>

    <style>
        .type-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-align: center;
            min-width: 80px;
        }

        .type-admin {
            background-color: #e74c3c;
            color: white;
            border: 1px solid #c0392b;
        }

        .type-cliente {
            background-color: #3498db;
            color: white;
            border: 1px solid #2980b9;
        }

        /* Action buttons */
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

        .btn-delete:hover {
            background-color: #c0392b;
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
            
            .action-buttons {
                flex-direction: column;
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
            
            .btn-novo {
                padding: 10px 16px;
                font-size: 14px;
                width: 100%;
                justify-content: center;
            }
            
            .action-buttons .btn-edit,
            .action-buttons .btn-delete {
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
    <div class="sidebar">
        <h2><i class="fa-solid fa-book"></i> Biblioteca Online</h2>
        
        <a href="${pageContext.request.contextPath}/home.jsp">
            <i class="fa-solid fa-home"></i>
            <span>Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/produto/listar">
            <i class="fa-solid fa-book"></i>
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
            
        <a href="${pageContext.request.contextPath}/carrinhoAdmin">
            <i class="fa-solid fa-cart-shopping"></i>
            <span>Carrinho</span>
        </a>
        
              
        <a href="${pageContext.request.contextPath}/logout">
            <i class="fa-solid fa-right-from-bracket"></i>
            <span>Sair</span>
        </a>
    </div>

    <!-- Header -->
    <div class="header">
        <h2><i class="fa-solid fa-users"></i> Gestão de Usuários</h2>
        
        <div class="header-right">
            <div class="user-info">
                <i class="fa-solid fa-user"></i>
                <span><%= usuario %> (<%= tipo %>)</span>
            </div>
           
        </div>
    </div>

    <!-- Main content -->
    <div class="main-content">
        
        <div class="page-header">
            <h1><i class="fa-solid fa-user-group"></i> Lista de Usuários</h1>
            <a href="${pageContext.request.contextPath}/criar_usuario.jsp" class="btn-novo">
                <i class="fa-solid fa-user-plus"></i> Novo Usuário
            </a>
        </div>
        
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th><i class="fa-solid fa-hashtag"></i> ID</th>
                        <th><i class="fa-solid fa-user"></i> Nome</th>
                        <th><i class="fa-solid fa-envelope"></i> Email</th>
                        <th><i class="fa-solid fa-phone"></i> Telefone</th>
                        <th><i class="fa-solid fa-user-tag"></i> Tipo</th>
                        <th><i class="fa-solid fa-gear"></i> Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (lista != null && !lista.isEmpty()) {
                            for (Usuario u : lista) {
                                String typeClass = "admin".equals(u.getTipo()) ? "type-admin" : "type-cliente";
                    %>
                    <tr>
                        <td class="id-cell">#<%= u.getIdUsuario() %></td>
                        <td><strong><%= u.getNome() %></strong></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getTelefone() != null && !u.getTelefone().isEmpty() ? u.getTelefone() : "N/A" %></td>
                        <td>
                            <span class="type-badge <%= typeClass %>">
                                <%= "admin".equals(u.getTipo()) ? "Administrador" : "Cliente" %>
                            </span>
                        </td>
                        <td>
                            <div class="action-buttons">
                                <a href="${pageContext.request.contextPath}/usuario/editar?id=<%= u.getIdUsuario() %>" 
                                   class="btn-edit">
                                    <i class="fa-solid fa-edit"></i> Editar
                                </a>
                                <a href="${pageContext.request.contextPath}/usuario/excluir?id=<%= u.getIdUsuario() %>"
                                   onclick="return confirm('Tem certeza que deseja excluir o usuário <%= u.getNome() %>?');"
                                   class="btn-delete">
                                    <i class="fa-solid fa-trash"></i> Excluir
                                </a>
                            </div>
                        </td>
                    </tr>
                    <%      }
                        } else { 
                    %>
                    <tr>
                        <td colspan="6" class="empty-message">
                            <div class="empty-icon">
                                <i class="fa-solid fa-user-slash"></i>
                            </div>
                            <h3>Nenhum usuário encontrado</h3>
                            <p>Clique em "Novo Usuário" para adicionar usuários.</p>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
    </div>

</body>
</html>