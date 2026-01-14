<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Pedido" %>

<%
    String usuario = (String) session.getAttribute("usuarioLogado");
    String tipo = (String) session.getAttribute("tipo");
    
    if (usuario == null || !"admin".equals(tipo)) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    
    List<Pedido> pedidos = (List<Pedido>) request.getAttribute("pedidos");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin - Empréstimos | Biblioteca Online</title>
    
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
        <link rel="stylesheet" href="../assets/css/style.css">
    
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

        .stats-summary {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .stat-item {
            background: white;
            padding: 15px 25px;
            border-radius: 8px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
            text-align: center;
            min-width: 150px;
        }

        .stat-value {
            font-size: 24px;
            font-weight: 700;
            color: #6B4C3B;
            margin-bottom: 5px;
        }

        .stat-label {
            color: #7f7f7f;
            font-size: 14px;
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

        :root{ --brand-dark: #8B572A; --brand-dark-2: #A0522D; --brand-accent:#f0c674; }
        .sidebar{ background: linear-gradient(135deg,var(--brand-dark),var(--brand-dark-2)) !important; }
        .sidebar h2 i{ color: var(--brand-accent) !important; }
        .sidebar a:hover, .sidebar a.active{ background-color: rgba(0,0,0,0.12) !important; }
        .header h2 i, .user-info i, th i, .page-header h1 i{ color: var(--brand-dark) !important; }
        .stat-value{ color: var(--brand-dark) !important; }
        th { border-bottom-color: var(--brand-dark) !important; }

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

        .total-cell {
            color: #27ae60;
            font-weight: 700;
            font-size: 16px;
        }

        /* Status badges */
        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            text-align: center;
            min-width: 100px;
        }

        .status-pendente {
            background-color: #fff3cd;
            color: #856404;
            border: 1px solid #ffeaa7;
        }

        .status-pago {
            background-color: #d5f4e6;
            color: #27ae60;
            border: 1px solid #a3e4c4;
        }

        .status-enviado {
            background-color: #d1ecf1;
            color: #0c5460;
            border: 1px solid #bee5eb;
        }

        .status-entregue {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .status-cancelado {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        /* Status form */
        .status-form {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .status-select {
            padding: 6px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 13px;
            color: #2C2C2C;
            background-color: #f9f9f9;
            min-width: 120px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .status-select:focus {
            outline: none;
            border-color: #6B4C3B;
            box-shadow: 0 0 0 2px rgba(107, 76, 59, 0.2);
        }

        /* Payment method */
        .payment-method {
            display: inline-block;
            padding: 4px 10px;
            background-color: #e8f4fc;
            color: #3498db;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 500;
        }

        /* Comprovative link */
        .comprovative-link {
            display: inline-flex;
            align-items: center;
            gap: 5px;
            background-color: #3498db;
            color: white;
            padding: 6px 12px;
            border-radius: 4px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .comprovative-link:hover {
            background-color: #2980b9;
            transform: translateY(-1px);
        }

        .no-comprovative {
            color: #7f7f7f;
            font-size: 12px;
            font-style: italic;
        }

        /* Action buttons */
        .action-buttons {
            display: flex;
            gap: 8px;
        }

        .btn-details {
            background-color: #6B4C3B;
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

        .btn-details:hover {
            background-color: #5a3d2e;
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

        /* Filter section */
        .filter-section {
            background: white;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.05);
        }

        .filter-row {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            align-items: center;
        }

        .filter-group {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .filter-group label {
            font-weight: 500;
            color: #2C2C2C;
            font-size: 14px;
        }

        .filter-select {
            padding: 8px 12px;
            border: 1px solid #ddd;
            border-radius: 4px;
            background-color: #f9f9f9;
            color: #2C2C2C;
            font-size: 14px;
            min-width: 150px;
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
            
            .stats-summary {
                width: 100%;
                justify-content: space-between;
            }
            
            .stat-item {
                flex: 1;
                min-width: 120px;
            }
            
            .table-container {
                overflow-x: auto;
            }
            
            table {
                min-width: 800px;
            }
            
            .filter-row {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .filter-group {
                width: 100%;
                justify-content: space-between;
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
            
            .stat-item {
                min-width: 100px;
                padding: 12px 15px;
            }
            
            .stat-value {
                font-size: 20px;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn-details {
                width: 100%;
                justify-content: center;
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
            <i class="fa-solid fa-book"></i>
            <span>Livros</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/usuario/listar">
            <i class="fa-solid fa-users"></i>
            <span>Usuários</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/admin/pedidos"  class="active">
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
        <h2><i class="fa-solid fa-receipt"></i> Gestão de Empréstimos</h2>
        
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
        
        <div class="page-header">
            <h1><i class="fa-solid fa-clipboard-list"></i> Todos os Empréstimos</h1>
            
            <div class="stats-summary">
                <%
                    int totalPedidos = pedidos != null ? pedidos.size() : 0;
                    int pendentes = 0;
                    int pagos = 0;
                    double totalValor = 0;
                    
                    if (pedidos != null) {
                        for (Pedido p : pedidos) {
                            totalValor += p.getTotal();
                            if ("pendente".equals(p.getEstado())) pendentes++;
                            if ("pago".equals(p.getEstado())) pagos++;
                        }
                    }
                %>
                <div class="stat-item">
                    <div class="stat-value"><%= totalPedidos %></div>
                    <div class="stat-label">Total</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value" style="color: #856404;"><%= pendentes %></div>
                    <div class="stat-label">Pendentes</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value" style="color: #27ae60;"><%= pagos %></div>
                    <div class="stat-label">Pagos</div>
                </div>
                <div class="stat-item">
                    <div class="stat-value"> <%= String.format("%.2f", totalValor).replace(".", ",") %> KZ</div>
                    <div class="stat-label">Valor Total</div>
                </div>
            </div>
        </div>
        
        <!-- Filtros -->
        <div class="filter-section">
            <div class="filter-row">
                <div class="filter-group">
                    <label for="filtro_estado">Filtrar por estado:</label>
                    <select id="filtro_estado" class="filter-select">
                        <option value="">Todos os estados</option>
                        <option value="pendente">Pendente</option>
                        <option value="pago">Pago</option>
                        <option value="enviado">Enviado</option>
                        <option value="entregue">Entregue</option>
                        <option value="cancelado">Cancelado</option>
                    </select>
                </div>
                
                <div class="filter-group">
                    <label for="filtro_metodo">Filtrar por pagamento:</label>
                    <select id="filtro_metodo" class="filter-select">
                        <option value="">Todos os métodos</option>
                        <option value="transferencia">Transferência</option>
                        <option value="express">Express</option>
                        <option value="pagamento_na_entrega">Pagamento na entreg</option>
                    </select>
                </div>
            </div>
        </div>
        
        <!-- Tabela de pedidos -->
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th><i class="fa-solid fa-hashtag"></i> ID</th>
                        <th><i class="fa-solid fa-user"></i> Usuário</th>
                        <th><i class="fa-solid fa-calendar"></i> Data</th>
                        <th><i class="fa-solid fa-credit-card"></i> Método</th>
                        <th><i class="fa-solid fa-circle"></i> Estado</th>
                        <th><i class="fa-solid fa-dollar-sign"></i> Total</th>
                       
                        <th><i class="fa-solid fa-gear"></i> Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        if (pedidos != null && !pedidos.isEmpty()) {
                            for (Pedido p : pedidos) {
                                String statusClass = "status-" + p.getEstado();
                                String statusText = "";
                                
                                // Substituindo switch por if-else (compatível com Java 1.5)
                                if ("pendente".equals(p.getEstado())) {
                                    statusText = "Pendente";
                                } else if ("pago".equals(p.getEstado())) {
                                    statusText = "Pago";
                                } else if ("enviado".equals(p.getEstado())) {
                                    statusText = "Enviado";
                                } else if ("entregue".equals(p.getEstado())) {
                                    statusText = "Entregue";
                                } else if ("cancelado".equals(p.getEstado())) {
                                    statusText = "Cancelado";
                                } else {
                                    statusText = p.getEstado();
                                }
                    %>
                    <tr data-estado="<%= p.getEstado() %>" data-metodo="<%= p.getMetodoPagamento() %>">
                        <td class="id-cell">#<%= p.getIdPedido() %></td>
                        <td><strong>ID: <%= p.getIdUsuario() %></strong></td>
                        <td><%= p.getDataPedido() %></td>
                        <td>
                            <span class="payment-method">
                                <i class="fa-solid fa-credit-card"></i> <%= p.getMetodoPagamento() %>
                            </span>
                        </td>
                        <td>
                            <form class="status-form" action="pedido_estado" method="post">
                                <input type="hidden" name="id_pedido" value="<%= p.getIdPedido() %>">
                                <span class="status-badge <%= statusClass %>">
                                    <%= statusText %>
                                </span>
                                <select name="estado" class="status-select" onchange="this.form.submit()">
                                    <option value="pendente" <%= "pendente".equals(p.getEstado()) ? "selected" : "" %>>Pendente</option>
                                    <option value="pago" <%= "pago".equals(p.getEstado()) ? "selected" : "" %>>Pago</option>
                                    <option value="enviado" <%= "enviado".equals(p.getEstado()) ? "selected" : "" %>>Enviado</option>
                                    <option value="entregue" <%= "entregue".equals(p.getEstado()) ? "selected" : "" %>>Entregue</option>
                                    <option value="cancelado" <%= "cancelado".equals(p.getEstado()) ? "selected" : "" %>>Cancelado</option>
                                </select>
                            </form>
                        </td>
                        <td class="total-cell"> <%= String.format("%.2f", p.getTotal()).replace(".", ",") %> KZ</td>
                       
                        <td>
                            <div class="action-buttons">
                                <a href="pedido_detalhes_admin?id=<%= p.getIdPedido() %>" 
                                   class="btn-details">
                                    <i class="fa-solid fa-info-circle"></i> Detalhes
                                </a>
                            </div>
                        </td>
                    </tr>
                    <%      }
                        } else { 
                    %>
                    <tr>
                        <td colspan="8" class="empty-message">
                            <div class="empty-icon">
                                <i class="fa-solid fa-shopping-cart"></i>
                            </div>
                            <h3>Nenhum pedido encontrado</h3>
                            <p>Ainda não há pedidos registrados no sistema.</p>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
        
    </div>

    <script>
        // Filtro de pedidos
        document.getElementById('filtro_estado').addEventListener('change', function() {
            filterTable();
        });
        
        document.getElementById('filtro_metodo').addEventListener('change', function() {
            filterTable();
        });
        
        function filterTable() {
            const estado = document.getElementById('filtro_estado').value;
            const metodo = document.getElementById('filtro_metodo').value;
            const rows = document.querySelectorAll('tbody tr[data-estado]');
            
            rows.forEach(row => {
                const rowEstado = row.getAttribute('data-estado');
                const rowMetodo = row.getAttribute('data-metodo');
                
                let show = true;
                
                if (estado && rowEstado !== estado) {
                    show = false;
                }
                
                if (metodo && rowMetodo !== metodo) {
                    show = false;
                }
                
                row.style.display = show ? '' : 'none';
            });
        }
        
        // Auto-submit status change
        document.querySelectorAll('.status-select').forEach(select => {
            select.addEventListener('change', function() {
                const form = this.closest('form');
                const statusBadge = form.querySelector('.status-badge');
                const statusText = this.options[this.selectedIndex].text;
                const statusValue = this.value;
                
                // Atualizar badge visualmente
                statusBadge.className = 'status-badge status-' + statusValue;
                statusBadge.textContent = statusText;
                
                // Mostrar loading
                const originalText = this.innerHTML;
                this.innerHTML = '<i class="fa-solid fa-spinner fa-spin"></i>';
                
                // Enviar formulário
                setTimeout(() => {
                    form.submit();
                }, 500);
            });
        });
    </script>

</body>
</html>