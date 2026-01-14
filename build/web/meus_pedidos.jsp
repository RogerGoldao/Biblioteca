<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.Pedido, java.text.SimpleDateFormat, java.sql.*, util.Conexao" %>
<%
    Integer idUsuario = (Integer) session.getAttribute("idUsuario");
    if (idUsuario == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int cartCount = 0;
    try {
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
    
    SimpleDateFormat sdf = new SimpleDateFormat("dd/MM/yyyy HH:mm");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Meus Empréstimos</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/pedidos.css">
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
        </i> Carrinho
    </a>
    <a href="${pageContext.request.contextPath}/meus_pedidos" class="active">
        <i class="fa-solid fa-book-reader"></i> Meus Empréstimos
    </a>
    <a href="${pageContext.request.contextPath}/logout">
        <i class="fa-solid fa-sign-out-alt"></i> Sair
    </a>
</div>

<!-- HEADER -->
<div class="header">
    <div class="header-left">
        <h2>Meus Empréstimos</h2>
    </div>
    <div class="header-right dropdown">
        <i class="fa-solid fa-user-circle user-icon"></i>
        <span><%= session.getAttribute("usuarioLogado") %></span>
        <div class="dropdown-content">
            <p>Perfil: <b>Cliente</b></p>
            <a href="${pageContext.request.contextPath}/logout">Sair</a>
        </div>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="pedidos-main">
    <!-- Header da Página -->
    

    <!-- Estatísticas -->
    <%
        List<Pedido> lista = (List<Pedido>) request.getAttribute("pedidos");
        int totalPedidos = (lista != null) ? lista.size() : 0;
        int pedidosPagos = 0;
        int pedidosPendentes = 0;
        
        if (lista != null) {
            for (Pedido p : lista) {
                if ("pago".equals(p.getEstado())) {
                    pedidosPagos++;
                } else if ("pendente".equals(p.getEstado())) {
                    pedidosPendentes++;
                }
            }
        }
    %>
    
    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon total">
                <i class="fa-solid fa-boxes"></i>
            </div>
                <div class="stat-content">
                <h3><%= totalPedidos %></h3>
                <p>Total de Empréstimos</p>
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-icon pago">
                <i class="fa-solid fa-check-circle"></i>
            </div>
                <div class="stat-content">
                <h3><%= pedidosPagos %></h3>
                <p>Empréstimos Concluídos</p>
            </div>
        </div>
        
        <div class="stat-card">
            <div class="stat-icon pendente">
                <i class="fa-solid fa-clock"></i>
            </div>
                <div class="stat-content">
                <h3><%= pedidosPendentes %></h3>
                <p>Empréstimos Pendentes</p>
            </div>
        </div>
    </div>

    <!-- Tabela de Pedidos -->
    <div class="pedidos-container">
            <div class="table-header">
            <h2><i class="fa-solid fa-list"></i> Lista de Empréstimos</h2>
            <div class="filtros-tabs">
                <button class="filtro-tab active" data-filter="all">
                    <i class="fa-solid fa-layer-group"></i> Todos
                </button>
                <button class="filtro-tab" data-filter="pago">
                    <i class="fa-solid fa-check-circle"></i> Concluídos
                </button>
                <button class="filtro-tab" data-filter="pendente">
                    <i class="fa-solid fa-clock"></i> Pendentes
                </button>
                <button class="filtro-tab" data-filter="cancelado">
                    <i class="fa-solid fa-times-circle"></i> Cancelados
                </button>
            </div>
        </div>
        
        <% if (lista != null && !lista.isEmpty()) { %>
            <table class="pedidos-table">
                <thead>
                    <tr>
                        <th>Número</th>
                        <th>Data</th>
                        <th>Pagamento</th>
                        <th>Status</th>
                        <th>Total</th>
                        <th>Ações</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Pedido p : lista) { 
                        String estado = p.getEstado();
                        String statusClass = "";
                        String statusIcon = "";
                        
                        if ("pago".equals(estado)) {
                            statusClass = "status-pago";
                            statusIcon = "fa-check-circle";
                        } else if ("pendente".equals(estado)) {
                            statusClass = "status-pendente";
                            statusIcon = "fa-clock";
                        } else {
                            statusClass = "status-cancelado";
                            statusIcon = "fa-times-circle";
                        }
                    %>
                    <tr class="pedido-row" data-status="<%= estado %>">
                        <td>
                            <span class="col-numero">#<%= p.getIdPedido() %></span>
                        </td>
                        <td>
                            <div class="col-data">
                                <i class="fa-regular fa-calendar"></i>
                                <%= sdf.format(p.getDataPedido()) %>
                            </div>
                        </td>
                        <td>
                            <div class="col-pagamento">
                                <i class="fa-solid fa-credit-card"></i>
                                <span><%= p.getMetodoPagamento() %></span>
                            </div>
                        </td>
                        <td>
                            <span class="status-badge <%= statusClass %>">
                                <i class="fa-solid <%= statusIcon %>"></i>
                                <%= estado.substring(0, 1).toUpperCase() + estado.substring(1) %>
                            </span>
                        </td>
                        <td class="col-total"> <%= String.format("%.2f", p.getTotal()) %> KZ</td>
                        <td class="col-acoes">
                            <div class="acoes-botoes">
                                <a href="pedido_detalhes?id=<%= p.getIdPedido() %>" 
                                   class="btn-acao btn-ver">
                                    <i class="fa-solid fa-eye"></i>
                                    Ver
                                </a>
                              
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
                <div class="pedidos-vazio">
                <i class="fa-solid fa-book-open"></i>
                <h3>Nenhum empréstimo encontrado</h3>
                <p>Você ainda não realizou nenhum empréstimo na biblioteca.</p>
                <a href="${pageContext.request.contextPath}/produto/listar_1" class="btn-acao btn-ver">
                    <i class="fa-solid fa-book"></i>
                    Explorar Livros
                </a>
            </div>
        <% } %>
        
  
    </div>
</div>

<script>
    // Filtro de Pedidos
    document.querySelectorAll('.filtro-tab').forEach(tab => {
        tab.addEventListener('click', function() {
            // Remove active de todos
            document.querySelectorAll('.filtro-tab').forEach(t => t.classList.remove('active'));
            // Adiciona active no clicado
            this.classList.add('active');
            
            const filter = this.dataset.filter;
            const rows = document.querySelectorAll('.pedido-row');
            
            rows.forEach(row => {
                if (filter === 'all') {
                    row.style.display = 'table-row';
                } else {
                    const rowStatus = row.dataset.status;
                    row.style.display = rowStatus === filter ? 'table-row' : 'none';
                }
            });
        });
    });
    
   
</script>
</body>
</html>