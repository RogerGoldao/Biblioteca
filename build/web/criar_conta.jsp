<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Criar Usuário | Biblioteca Online</title>
    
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
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
            background-image: linear-gradient(135deg, #f8f4e9 0%, #e8e0d0 100%);
        }
        
        .container {
            width: 100%;
            max-width: 500px;
            background-color: white;
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(139, 87, 42, 0.15);
        }
        
        .header {
            text-align: center;
            margin-bottom: 30px;
        }
        
        .logo {
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            color: #8B572A;
        }
        
        .logo i {
            font-size: 32px;
            margin-right: 10px;
            color: #8B572A;
        }
        
        .logo h1 {
            font-size: 24px;
            font-weight: 700;
            color: #8B572A;
        }
        
        .header h2 {
            color: #5a4a3f;
            font-size: 22px;
            margin-bottom: 10px;
            font-weight: 600;
        }
        
        .header p {
            color: #7a6a5f;
            font-size: 14px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #5a4a3f;
            font-weight: 500;
            font-size: 14px;
        }
        
        .input-with-icon {
            position: relative;
        }
        
        .input-with-icon i {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #a0907f;
            font-size: 16px;
        }
        
        .input-with-icon input,
        .input-with-icon select {
            width: 100%;
            padding: 15px 15px 15px 45px;
            border: 1px solid #e0d6c9;
            border-radius: 8px;
            font-size: 15px;
            color: #5a4a3f;
            background-color: #f9f7f2;
            transition: all 0.3s ease;
        }
        
        .input-with-icon input:focus,
        .input-with-icon select:focus {
            outline: none;
            border-color: #8B572A;
            box-shadow: 0 0 0 2px rgba(139, 87, 42, 0.2);
            background-color: white;
        }
        
        .input-with-icon select {
            appearance: none;
            cursor: pointer;
            background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%235a4a3f' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 15px;
            padding-right: 40px;
        }
        
        .required::after {
            content: " *";
            color: #e74c3c;
        }
        
        .submit-btn {
            width: 100%;
            background-color: #8B572A;
            color: white;
            border: none;
            padding: 16px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .submit-btn:hover {
            background-color: #6b4220;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(139, 87, 42, 0.25);
        }
        
        .submit-btn:active {
            transform: translateY(0);
        }
        
        .login-link {
            text-align: center;
            margin-top: 25px;
            padding-top: 20px;
            border-top: 1px solid #e0d6c9;
            color: #7a6a5f;
            font-size: 14px;
        }
        
        .login-link a {
            color: #8B572A;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s;
        }
        
        .login-link a:hover {
            color: #6b4220;
            text-decoration: underline;
        }
        
        .message {
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            font-size: 14px;
            animation: fadeIn 0.5s ease;
        }
        
        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border-left: 4px solid #e74c3c;
        }
        
        .message.success {
            background-color: #d4edda;
            color: #155724;
            border-left: 4px solid #27ae60;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        /* Responsividade */
        @media (max-width: 600px) {
            .container {
                padding: 30px 20px;
            }
            
            .logo h1 {
                font-size: 20px;
            }
            
            .header h2 {
                font-size: 20px;
            }
        }
        
        @media (max-width: 400px) {
            .container {
                padding: 20px 15px;
            }
            
            .input-with-icon input,
            .input-with-icon select {
                padding: 12px 12px 12px 40px;
            }
            
            .submit-btn {
                padding: 14px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    
    <div class="header">
        <div class="logo">
            <i class="fa-solid fa-book"></i>
            <h1>Biblioteca Online</h1>
        </div>
        <h2>Criar Nova Conta</h2>
        <p>Preencha o formulário abaixo para se cadastrar</p>
    </div>
    
    <!-- Mensagens de erro/sucesso -->
    <%
        String error = request.getParameter("error");
        if (error != null) {
    %>
        <div class="message error">
            <i class="fa-solid fa-triangle-exclamation"></i> 
            <% 
                if (error.equals("email_exists")) {
                    out.print("Este email já está cadastrado.");
                } else if (error.equals("database")) {
                    out.print("Erro no servidor. Tente novamente.");
                } else {
                    out.print("Erro ao cadastrar. Verifique os dados.");
                }
            %>
        </div>
    <% } %>
    
    <%
        String success = request.getParameter("success");
        if (success != null) {
    %>
        <div class="message success">
            <i class="fa-solid fa-circle-check"></i> 
            Cadastro realizado com sucesso!
        </div>
    <% } %>
    
    <form action="${pageContext.request.contextPath}/usuario/cadastrarCliente" method="post">
        
        <div class="form-group">
            <label for="nome" class="required">Nome Completo</label>
            <div class="input-with-icon">
                <i class="fa-solid fa-user"></i>
                <input type="text" name="nome" id="nome" placeholder="Digite seu nome completo" required>
            </div>
        </div>
        
        <div class="form-group">
            <label for="email" class="required">Email</label>
            <div class="input-with-icon">
                <i class="fa-solid fa-envelope"></i>
                <input type="email" name="email" id="email" placeholder="seu.email@exemplo.com" required>
            </div>
        </div>
        
        <div class="form-group">
            <label for="telefone">Telefone</label>
            <div class="input-with-icon">
                <i class="fa-solid fa-phone"></i>
                <input type="text" name="telefone" id="telefone" placeholder="(00) 00000-0000">
            </div>
        </div>
        
        <div class="form-group">
            <label for="endereco">Endereço</label>
            <div class="input-with-icon">
                <i class="fa-solid fa-house"></i>
                <input type="text" name="endereco" id="endereco" placeholder="Rua, número, bairro">
            </div>
        </div>
        
        <div class="form-group">
            <label for="senha" class="required">Senha</label>
            <div class="input-with-icon">
                <i class="fa-solid fa-lock"></i>
                <input type="password" name="senha" id="senha" placeholder="Crie uma senha segura" required>
            </div>
        </div>
        
        <div class="form-group">
            <label for="tipo" class="required">Tipo de Conta</label>
            <div class="input-with-icon">
                <i class="fa-solid fa-user-tag"></i>
                <select name="tipo" id="tipo" required>
                    <option value="cliente" selected>Cliente</option>
                    <option value="admin">Admin</option>
                </select>
            </div>
        </div>
        
        <button type="submit" class="submit-btn">
            <i class="fa-solid fa-user-plus"></i> Criar Conta
        </button>
        
    </form>
    
    <div class="login-link">
        Já tem uma conta? <a href="${pageContext.request.contextPath}/login.jsp">Faça login aqui</a>
    </div>
    
</div>

</body>
</html>