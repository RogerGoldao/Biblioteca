<%@ page contentType="text/html;charset=UTF-8" %>

<%
    String usuario = (String) session.getAttribute("usuarioLogado");
    if (usuario == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Cadastrar Livro | Biblioteca Online</title>
    <meta charset="UTF-8">
    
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

        /* Form container */
        .form-container {
            max-width: 700px;
            margin: 0 auto;
            background: white;
            border-radius: 12px;
            padding: 40px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

        .page-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid #6B4C3B;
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
        }

        .back-btn i {
            color: #6B4C3B;
        }

        /* Form styling */
        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #2C2C2C;
            font-size: 15px;
        }

        .form-group label i {
            color: #6B4C3B;
            margin-right: 8px;
            width: 20px;
        }

        .form-control {
            width: 100%;
            padding: 12px 16px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            color: #2C2C2C;
            background-color: #f9f9f9;
            transition: all 0.3s;
        }

        .form-control:focus {
            outline: none;
            border-color: #6B4C3B;
            box-shadow: 0 0 0 3px rgba(107, 76, 59, 0.1);
            background-color: white;
        }

        .form-control::placeholder {
            color: #999;
        }

        textarea.form-control {
            min-height: 120px;
            resize: vertical;
            font-family: inherit;
            line-height: 1.5;
        }

        .required::after {
            content: " *";
            color: #e74c3c;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 25px;
        }

        /* Buttons */
        .form-buttons {
            display: flex;
            gap: 15px;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid #eee;
        }

        .btn {
            padding: 14px 28px;
            border-radius: 6px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            text-decoration: none;
            min-width: 150px;
        }

        .btn-primary {
            background-color: #6B4C3B;
            color: white;
        }

        .btn-primary:hover {
            background-color: #5a3d2e;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(107, 76, 59, 0.3);
        }

        .btn-secondary {
            background-color: #f5f5f5;
            color: #2C2C2C;
        }

        .btn-secondary:hover {
            background-color: #e0e0e0;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        /* Alert messages */
        .alert {
            padding: 15px 20px;
            border-radius: 6px;
            margin-bottom: 25px;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success {
            background-color: #d5f4e6;
            color: #155724;
            border-left: 4px solid #27ae60;
        }

        .alert-error {
            background-color: #f8d7da;
            color: #721c24;
            border-left: 4px solid #e74c3c;
        }

        .alert i {
            font-size: 18px;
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
            
            .form-container {
                padding: 25px;
            }
            
            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }
            
            .form-buttons {
                flex-direction: column;
            }
            
            .btn {
                width: 100%;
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
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
        }
    </style>
</head>
<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2><i class="fa-solid fa-shop"></i> Loja Online</h2>
        
        <a href="home.jsp">
            <i class="fa-solid fa-home"></i>
            <span>Dashboard</span>
        </a>
        
        <a href="${pageContext.request.contextPath}/produto/listar">
            <i class="fa-solid fa-boxes-stacked"></i>
            <span>Livros</span>
        </a>
        
        <a href="#">
            <i class="fa-solid fa-users"></i>
            <span>Clientes</span>
        </a>
        
        <a href="#">
            <i class="fa-solid fa-cart-shopping"></i>
            <span>Pedidos</span>
        </a>
        
        <a href="#">
            <i class="fa-solid fa-chart-bar"></i>
            <span>Relatórios</span>
        </a>
        
        <a href="#">
            <i class="fa-solid fa-cog"></i>
            <span>Configurações</span>
        </a>
    </div>

    <!-- Header -->
    <div class="header">
        <h2><i class="fa-solid fa-box-plus"></i> Cadastrar Produto</h2>
        
        <div class="header-right">
            <div class="user-info">
                <i class="fa-solid fa-user"></i>
                <span><%= usuario %></span>
            </div>
            <a href="${pageContext.request.contextPath}/logout" class="logout-btn">
                <i class="fa-solid fa-sign-out-alt"></i> Sair
            </a>
        </div>
    </div>

    <!-- Conteúdo principal -->
    <div class="main-content">
        
        <div class="form-container">
            
            <div class="page-header">
                <a href="${pageContext.request.contextPath}/produto/listar" class="back-btn">
                    <i class="fa-solid fa-arrow-left"></i> Voltar
                </a>
                <h1><i class="fa-solid fa-book"></i> Novo Livro</h1>
            </div>
            
            <% 
                String success = request.getParameter("success");
                String error = request.getParameter("error");
                
                if (success != null) {
            %>
                <div class="alert alert-success">
                    <i class="fa-solid fa-circle-check"></i>
                    Livro cadastrado com sucesso!
                </div>
            <% } %>
            
            <% if (error != null) { %>
                <div class="alert alert-error">
                    <i class="fa-solid fa-circle-exclamation"></i>
                    Erro ao cadastrar livro. Tente novamente.
                </div>
            <% } %>
            
            <form action="${pageContext.request.contextPath}/produto/cadastrar" method="post" enctype="multipart/form-data" accept-charset="UTF-8">
                
                <div class="form-group">
                    <label for="nome" class="required">
                        <i class="fa-solid fa-tag"></i> Nome do Livro
                    </label>
                    <input type="text" 
                           id="nome" 
                           name="nome" 
                           class="form-control" 
                           placeholder="Digite o nome do produto"
                           required>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                            <label for="autor" class="required">
                                <i class="fa-solid fa-user"></i> Autor
                            </label>
                            <input type="text" 
                                   id="autor" 
                                   name="autor" 
                                   class="form-control" 
                                   placeholder="Nome do autor"
                                   required>
                    </div>
                    
                    <div class="form-group">
                        <label for="preco" class="required">
                            <i class="fa-solid fa-dollar-sign"></i> Preço
                        </label>
                        <input type="number" 
                               id="preco" 
                               name="preco" 
                               step="0.01" 
                               min="0.01" 
                               class="form-control" 
                               placeholder="0.00"
                               required>
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="categoria" class="required">
                        <i class="fa-solid fa-layer-group"></i> Categoria
                    </label>
                    <select id="categoria" name="categoria" class="form-control" required>
                        <option value="" disabled selected>Selecione a categoria</option>
                        <option value="Ficção">Ficção</option>
                        <option value="Ci&ecirc;ncia">Ci&ecirc;ncia</option>
                        <option value="História">História</option>
                        <option value="Romance">Romance</option>
                        <option value="Fantasia">Fantasia</option>
                        <option value="Não-Ficção">Não-Ficção</option>
                        <option value="Infantojuvenil">Infantojuvenil</option>
                    </select>
                </div>
                
                <div class="form-row">
                    <div class="form-group">
                        <label for="quantidade" class="required">
                            <i class="fa-solid fa-box"></i> Quantidade
                        </label>
                        <input type="number" 
                               id="quantidade" 
                               name="quantidade" 
                               min="0" 
                               class="form-control" 
                               placeholder="Quantidade disponível"
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label for="imagem">
                            <i class="fa-solid fa-image"></i> Imagem de capa (opcional)
                        </label>
                        <input type="file" 
                               id="imagem" 
                               name="imagem" 
                               accept="image/*"
                               class="form-control">
                        <small style="color: #666; font-size: 13px; margin-top: 5px; display: block;">
                            Imagem de capa (jpg/png/gif/webp). Opcional.
                        </small>
                    </div>

                    <div class="form-group">
                        <label for="arquivo_pdf">
                            <i class="fa-solid fa-file-pdf"></i> Anexo PDF (opcional)
                        </label>
                        <input type="file"
                               id="arquivo_pdf"
                               name="arquivo_pdf"
                               accept="application/pdf"
                               class="form-control">
                        <small style="color: #666; font-size: 13px; margin-top: 5px; display: block;">
                            Anexo PDF ficará disponível para o cliente após finalizar compra.
                        </small>
                    </div>
                </div>
                
                <div class="form-buttons">
                    <button type="submit" class="btn btn-primary">
                        <i class="fa-solid fa-save"></i> Salvar Livro
                    </button>
                    <a href="${pageContext.request.contextPath}/produto/listar" class="btn btn-secondary">
                        <i class="fa-solid fa-times"></i> Cancelar
                    </a>
                </div>
                
            </form>
        </div>
        
    </div>

</body>
</html>