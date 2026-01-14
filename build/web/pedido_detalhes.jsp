<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*, model.ItemPedido, java.text.DecimalFormat, model.Pedido" %>
<%
    // Dados do pedido vindos do servlet
    Pedido pedido = (Pedido) request.getAttribute("pedido");
    List<ItemPedido> lista = (List<ItemPedido>) request.getAttribute("itens");
    
    // Dados formatados
    String dataFormatada = (String) request.getAttribute("dataFormatada");
    Double totalCalculado = (Double) request.getAttribute("totalCalculado");
    
    double total = 0;
    DecimalFormat df = new DecimalFormat("#,##0.00");
    
    // Calcular total
    if (lista != null) {
        for (ItemPedido i : lista) {
            total += i.getSubtotal();
        }
    }
    
    // Usar total calculado se disponível, senão usar do pedido
    if (totalCalculado != null && totalCalculado > 0) {
        total = totalCalculado;
    } else if (pedido != null && pedido.getTotal() > 0) {
        total = pedido.getTotal();
    }
    
    // Informações do pedido
    String numeroPedido = "";
    String dataPedido = "Data não disponível";
    String metodoPagamento = "Não especificado";
    String statusPedido = "pendente";
    
    if (pedido != null) {
        numeroPedido = String.valueOf(pedido.getIdPedido());
        
        // Data formatada
        if (dataFormatada != null && !dataFormatada.isEmpty()) {
            dataPedido = dataFormatada;
        } else if (pedido.getDataPedido() != null) {
            dataPedido = pedido.getDataPedido().toString();
        }
        
        // Método de pagamento
        if (pedido.getMetodoPagamento() != null && !pedido.getMetodoPagamento().isEmpty()) {
            metodoPagamento = pedido.getMetodoPagamento();
        }
        
        // Status
        if (pedido.getEstado() != null && !pedido.getEstado().isEmpty()) {
            statusPedido = pedido.getEstado();
        }
    }
    
    // Definir classe CSS para o status
    String statusClass = "";
    String statusIcon = "";
    
    if ("pago".equalsIgnoreCase(statusPedido)) {
        statusClass = "status-pago";
        statusIcon = "fa-check-circle";
    } else if ("pendente".equalsIgnoreCase(statusPedido)) {
        statusClass = "status-pendente";
        statusIcon = "fa-clock";
    } else if ("cancelado".equalsIgnoreCase(statusPedido)) {
        statusClass = "status-cancelado";
        statusIcon = "fa-times-circle";
    } else if ("enviado".equalsIgnoreCase(statusPedido) || 
               "enviado".equalsIgnoreCase(statusPedido)) {
        statusClass = "status-pago";
        statusIcon = "fa-truck";
    } else if ("entregue".equalsIgnoreCase(statusPedido) || 
               "concluido".equalsIgnoreCase(statusPedido)) {
        statusClass = "status-pago";
        statusIcon = "fa-box";
    } else {
        statusClass = "status-pendente";
        statusIcon = "fa-question-circle";
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Detalhes do Pedido</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/pedidos.css">
    <style>
        /* Estilos adicionais (mantenha os mesmos que você já tinha) */
        .page-content {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }
        
        .cards-container {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 30px;
            align-items: start;
        }
        
        @media (max-width: 1100px) {
            .cards-container {
                grid-template-columns: 1fr;
            }
        }
        
        .buttons-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }
        
        .button-group {
            display: flex;
            gap: 15px;
        }
        
        /* Estilos adicionais para melhor posicionamento */
        .page-content {
            display: flex;
            flex-direction: column;
            gap: 30px;
        }
        
        .cards-container {
            display: grid;
            grid-template-columns: 1fr 400px;
            gap: 30px;
            align-items: start;
        }
        
        @media (max-width: 1100px) {
            .cards-container {
                grid-template-columns: 1fr;
            }
        }
        
        .buttons-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #e0e0e0;
        }
        
        .button-group {
            display: flex;
            gap: 15px;
        }
        
        /* Ajustes nos cards */
        .main-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            height: 100%;
        }
        
        .summary-card {
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
            position: sticky;
            top: 100px;
        }
        
        /* Ajustes no header da página */
        .page-title {
            text-align: center;
            margin-bottom: 10px;
        }
        
        .page-subtitle {
            text-align: center;
            color: #7f7f7f;
            margin-bottom: 30px;
        }
        
        /* Ajustes nos itens */
        .item-details-grid {
            display: grid;
            grid-template-columns: auto 1fr auto;
            align-items: center;
            gap: 25px;
            padding: 20px;
            border-bottom: 1px solid #eee;
        }
        
        .item-details-grid:last-child {
            border-bottom: none;
        }
        
        .item-image-container {
            width: 100px;
            height: 100px;
            border-radius: 10px;
            overflow: hidden;
            background: #f5f5f5;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }
        
        .item-image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }
        
        .item-info-container {
            padding-right: 20px;
        }
        
        .item-price-container {
            text-align: right;
            min-width: 150px;
        }
        
        /* Estilo para botões */
        .btn-custom {
            padding: 14px 28px;
            border-radius: 8px;
            font-weight: 500;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            font-size: 16px;
        }
        
        .btn-primary-custom {
            background: #6B4C3B;
            color: white;
        }
        
        .btn-primary-custom:hover {
            background: #5a3f2f;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(107, 76, 59, 0.3);
        }
        
        .btn-secondary-custom {
            background: #f5f5f5;
            color: #6B4C3B;
            border: 2px solid #e0e0e0;
        }
        
        .btn-secondary-custom:hover {
            background: #f0f0f0;
            border-color: #6B4C3B;
        }
        
        .btn-print-custom {
            background: #4a5568;
            color: white;
        }
        
        .btn-print-custom:hover {
            background: #3a4558;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(74, 85, 104, 0.3);
        }
        
        /* Status personalizado */
        .status-badge-custom {
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            min-width: 120px;
            justify-content: center;
        }
        
        .status-enviado {
            background: #e8f4fd;
            color: #2b6cb0;
            border: 1px solid #bee3f8;
        }
        
        .status-entregue {
            background: #f0fff4;
            color: #2f855a;
            border: 1px solid #c6f6d5;
        }
        
        /* Informações do pedido */
        .info-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .info-row:last-child {
            border-bottom: none;
        }
        
        .info-label {
            color: #7f7f7f;
            font-weight: 500;
        }
        
        .info-value {
            color: #2C2C2C;
            font-weight: 600;
        }
        
        /* Formatação de data */
        .date-value {
            font-family: monospace;
            color: #666;
        }
    </style>
</head>
<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2><i class="fa-solid fa-shop"></i> Loja Online</h2>
    <a href="${pageContext.request.contextPath}/produto/listar_1">
        <i class="fa-solid fa-box"></i> Produtos
    </a>
    <a href="${pageContext.request.contextPath}/carrinho">
        <i class="fa-solid fa-cart-shopping"></i> Carrinho
    </a>
    <a href="${pageContext.request.contextPath}/meus_pedidos" class="active">
        <i class="fa-solid fa-boxes"></i> Meus Pedidos
    </a>
    <a href="${pageContext.request.contextPath}/logout">
        <i class="fa-solid fa-sign-out-alt"></i> Sair
    </a>
</div>

<!-- HEADER -->
<div class="header">
    <div class="header-left">
        <h2>Detalhes do Pedido</h2>
    </div>
    <div class="header-right">
        <div class="dropdown">
            <i class="fa-solid fa-user-circle user-icon"></i>
            <span><%= session.getAttribute("usuarioLogado") %></span>
        </div>
    </div>
</div>

<!-- MAIN CONTENT -->
<div class="pedidos-main">
    <!-- Header da Página -->
    <div class="page-header">
        <h1 class="page-title">
            <i class="fa-solid fa-file-invoice"></i> Pedido #<%= numeroPedido %>
        </h1>
        <p class="page-subtitle">Visualize todos os detalhes e itens do seu pedido</p>
    </div>
 <!-- Conteúdo Principal -->
    <div class="page-content">
        <!-- Container dos Cards -->
        <div class="cards-container">
            <!-- Card Principal: Itens do Pedido -->
            <div class="main-card">
                <div class="table-header">
                    <h2><i class="fa-solid fa-box-open"></i> Itens do Pedido</h2>
                </div>
                
                <% if (lista != null && !lista.isEmpty()) { 
                    for (ItemPedido i : lista) { 
                %>
                <div class="item-details-grid">
                    <div class="item-image-container">
                        <% if (i.getProduto().getImagem() != null && !i.getProduto().getImagem().isEmpty()) { %>
                            <img src="${pageContext.request.contextPath}/uploads/<%= i.getProduto().getImagem() %>" 
                                 alt="<%= i.getProduto().getNome() %>">
                        <% } else { %>
                            <i class="fa-solid fa-image" style="font-size: 40px; color: #ccc;"></i>
                        <% } %>
                    </div>
                    
                    <div class="item-info-container">
                        <h3 class="item-nome" style="margin-bottom: 8px; color: #2C2C2C;">
                            <%= i.getProduto().getNome() %>
                        </h3>
                        <div class="item-detalhes" style="color: #7f7f7f; margin-bottom: 5px;">
                            <i class="fa-solid fa-hashtag"></i> Código: <%= i.getProduto().getIdProduto() %>
                        </div>
                        <div class="item-detalhes" style="color: #7f7f7f;">
                            <i class="fa-solid fa-cube"></i> Quantidade: <%= i.getQuantidade() %> unidades
                        </div>
                        <%
                            String pdfFile = null;
                            try { pdfFile = i.getProduto().getArquivoPdf(); } catch (Exception ex) { pdfFile = null; }
                            boolean hasPdf = pdfFile != null && !pdfFile.trim().isEmpty();
                        %>
                        <% if ("pago".equalsIgnoreCase(statusPedido) && hasPdf) { %>
                            <div style="margin-top:12px;">
                                <a href="${pageContext.request.contextPath}/uploads/<%= pdfFile %>" target="_blank" class="btn-custom btn-primary-custom">
                                    <i class="fa-solid fa-eye"></i> Ler online
                                </a>
                                <a href="${pageContext.request.contextPath}/uploads/<%= pdfFile %>" download class="btn-custom btn-secondary-custom" style="margin-left:10px;">
                                    <i class="fa-solid fa-download"></i> Baixar
                                </a>
                            </div>
                        <% } %>
                    </div>
                    
                    <div class="item-price-container">
                        <div class="preco-unitario" style="color: #7f7f7f; margin-bottom: 8px;">
                            <%= df.format(i.getPrecoUnit()) %> KZ cada
                        </div>
                        <div class="preco-total" style="font-weight: 700; color: #6B4C3B; font-size: 18px;">
                            <%= df.format(i.getSubtotal()) %> KZ
                        </div>
                    </div>
                </div>
                <% } 
                } else { %>
                <div class="pedidos-vazio" style="padding: 40px 20px;">
                    <i class="fa-solid fa-box-open" style="font-size: 48px;"></i>
                    <h3>Nenhum item encontrado</h3>
                    <p>Este pedido não contém itens.</p>
                </div>
                <% } %>
            </div>

            <!-- Card Lateral: Informações do Pedido -->
            <div class="summary-card">
                <div class="table-header" style="margin-bottom: 25px;">
                    <h2><i class="fa-solid fa-info-circle"></i> Informações do Pedido</h2>
                </div>
                
                <div class="info-row">
                    <span class="info-label">Número do Pedido</span>
                    <span class="info-value">#<%= numeroPedido %></span>
                </div>
                
                <div class="info-row">
                    <span class="info-label">Data do Pedido</span>
                    <span class="info-value date-value">
                        <i class="fa-solid fa-calendar"></i> <%= dataPedido %>
                    </span>
                </div>
                
                <div class="info-row">
                    <span class="info-label">Método de Pagamento</span>
                    <span class="info-value">
                        <i class="fa-solid fa-credit-card"></i> <%= metodoPagamento %>
                    </span>
                </div>
                
                <div class="info-row">
                    <span class="info-label">Status</span>
                    <span class="status-badge <%= statusClass %>" 
                          style="padding: 8px 16px; border-radius: 20px;">
                        <i class="fa-solid <%= statusIcon %>"></i>
                        <%= statusPedido.substring(0, 1).toUpperCase() + statusPedido.substring(1) %>
                    </span>
                </div>
                
                <div style="background: #f9f9f9; padding: 20px; border-radius: 8px; margin-top: 30px;">
                    <div style="margin-bottom: 15px; text-align: center;">
                        <h3 style="color: #2C2C2C; margin-bottom: 20px;">
                            <i class="fa-solid fa-calculator"></i> Resumo Financeiro
                        </h3>
                    </div>
                    
                    <div class="info-row">
                        <span class="info-label">Subtotal</span>
                        <span class="info-value"><%= df.format(total) %> KZ</span>
                    </div>
                    
                    <div class="info-row" style="border-top: 2px solid #6B4C3B; padding-top: 15px; margin-top: 15px;">
                        <span class="info-label" style="font-weight: 700; font-size: 18px;">Total</span>
                        <span class="info-value" style="font-weight: 700; color: #6B4C3B; font-size: 22px;">
                            <%= df.format(total) %> KZ
                        </span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Container dos Botões -->
        <div class="buttons-container">
            <div class="button-group">
                <a href="${pageContext.request.contextPath}/meus_pedidos" 
                   class="btn-custom btn-secondary-custom">
                    <i class="fa-solid fa-arrow-left"></i>
                    Voltar para Pedidos
                </a>
                
                <a href="${pageContext.request.contextPath}/produto/listar_1" 
                   class="btn-custom btn-primary-custom">
                    <i class="fa-solid fa-bag-shopping"></i>
                    Continuar Comprando
                </a>
            </div>
        </div>
    </div>
</div>

</body>
</html>