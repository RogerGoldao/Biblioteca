<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login | Biblioteca Online</title>
    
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
            background-image: linear-gradient(to bottom right, #f8f4e9, #e8e0d0);
        }
        
        .login-container {
            width: 100%;
            max-width: 1000px;
            display: flex;
            border-radius: 15px;
            overflow: hidden;
            box-shadow: 0 10px 30px rgba(139, 87, 42, 0.15);
        }
        
        /* Lado esquerdo com branding */
        .brand-side {
            flex: 1;
            background: linear-gradient(135deg, #8B572A 0%, #A0522D 100%);
            color: white;
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }
        
        .brand-side::before {
            content: '';
            position: absolute;
            top: -50px;
            right: -50px;
            width: 150px;
            height: 150px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
        }
        
        .brand-side::after {
            content: '';
            position: absolute;
            bottom: -30px;
            left: -30px;
            width: 100px;
            height: 100px;
            background: rgba(255, 255, 255, 0.08);
            border-radius: 50%;
        }
        
        .brand-logo {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
            position: relative;
            z-index: 1;
        }
        
        .brand-logo i {
            font-size: 38px;
            color: #f0c674;
            margin-right: 15px;
        }
        
        .brand-logo h1 {
            font-size: 30px;
            font-weight: 700;
            color: #fff;
        }
        
        .brand-tagline {
            margin-bottom: 30px;
            line-height: 1.6;
            opacity: 0.9;
            font-size: 16px;
            position: relative;
            z-index: 1;
        }
        
        .brand-features {
            list-style-type: none;
            margin-top: 20px;
            position: relative;
            z-index: 1;
        }
        
        .brand-features li {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            font-size: 14px;
        }
        
        .brand-features i {
            color: #f0c674;
            margin-right: 10px;
            font-size: 14px;
        }
        
        /* Lado direito com formulário */
        .login-box {
            flex: 1;
            background-color: white;
            padding: 50px 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        
        .login-header {
            text-align: center;
            margin-bottom: 35px;
        }
        
        .login-header h2 {
            color: #8B572A;
            font-size: 26px;
            margin-bottom: 8px;
        }
        
        .login-header p {
            color: #7a6a5f;
            font-size: 15px;
        }
        
        .input-group {
            display: flex;
            align-items: center;
            background-color: #f9f7f2;
            border-radius: 8px;
            padding: 0 18px;
            margin-bottom: 20px;
            border: 1px solid #e0d6c9;
            transition: all 0.3s ease;
        }
        
        .input-group:focus-within {
            border-color: #8B572A;
            box-shadow: 0 0 0 2px rgba(139, 87, 42, 0.2);
        }
        
        .input-group i {
            color: #a0907f;
            font-size: 16px;
            margin-right: 12px;
        }
        
        .input-group input {
            width: 100%;
            padding: 16px 0;
            border: none;
            outline: none;
            background-color: transparent;
            font-size: 15px;
            color: #5a4a3f;
        }
        
        .input-group input::placeholder {
            color: #a0907f;
        }
        
        .form-options {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            font-size: 14px;
        }
        
        .remember-me {
            display: flex;
            align-items: center;
            color: #5a4a3f;
        }
        
        .remember-me input {
            margin-right: 6px;
            accent-color: #8B572A;
        }
        
        .forgot-password {
            color: #8B572A;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
        }
        
        .forgot-password:hover {
            color: #6b4220;
            text-decoration: underline;
        }
        
        .login-btn {
            background-color: #8B572A;
            color: white;
            border: none;
            padding: 16px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
            letter-spacing: 0.5px;
        }
        
        .login-btn:hover {
            background-color: #6b4220;
            transform: translateY(-2px);
            box-shadow: 0 5px 12px rgba(139, 87, 42, 0.25);
        }
        
        .divider {
            text-align: center;
            position: relative;
            margin: 20px 0;
            color: #a0907f;
            font-size: 13px;
        }
        
        .divider::before {
            content: "";
            position: absolute;
            top: 50%;
            left: 0;
            width: 45%;
            height: 1px;
            background-color: #e0d6c9;
        }
        
        .divider::after {
            content: "";
            position: absolute;
            top: 50%;
            right: 0;
            width: 45%;
            height: 1px;
            background-color: #e0d6c9;
        }
        
        .register-link {
            text-align: center;
            color: #7a6a5f;
            font-size: 14px;
            margin-top: 15px;
        }
        
        .register-link a {
            color: #8B572A;
            text-decoration: none;
            font-weight: 600;
        }
        
        .register-link a:hover {
            text-decoration: underline;
        }
        
        .erro {
            background-color: #fef3f2;
            color: #d64545;
            padding: 12px;
            border-radius: 6px;
            margin-top: 15px;
            text-align: center;
            font-size: 14px;
            border-left: 4px solid #d64545;
            animation: fadeIn 0.5s ease;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .login-container {
                flex-direction: column;
                max-width: 450px;
            }
            
            .brand-side {
                padding: 30px 25px;
            }
            
            .login-box {
                padding: 35px 25px;
            }
        }
        
        @media (max-width: 480px) {
            .form-options {
                flex-direction: column;
                align-items: flex-start;
            }
            
            .forgot-password {
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>

<div class="login-container">
    
    <!-- Lado esquerdo com branding -->
    <div class="brand-side">
        <div class="brand-logo">
            <i class="fa-solid fa-book"></i>
            <h1>Biblioteca Online</h1>
        </div>
        
        <div class="brand-tagline">
            <p>Bem-vindo de volta à nossa biblioteca! Faça login para acessar sua conta, gerenciar empréstimos e explorar o acervo de livros.</p>
        </div>
        
        <ul class="brand-features">
            <li><i class="fa-solid fa-check"></i> Acervo diversificado de livros</li>
            <li><i class="fa-solid fa-check"></i> Empréstimos e reservas online</li>
            <li><i class="fa-solid fa-check"></i> Histórico de empréstimos</li>
            <li><i class="fa-solid fa-check"></i> Atendimento dedicado aos leitores</li>
        </ul>
    </div>
    
    <!-- Lado direito com formulário -->
    <div class="login-box">
        <div class="login-header">
            <h2>Faça seu login</h2>
            <p>Entre com suas credenciais para continuar</p>
        </div>
        
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="input-group">
                <i class="fa-solid fa-envelope"></i>
                <input type="email" name="email" placeholder="Seu endereço de email" required>
            </div>
            
            <div class="input-group">
                <i class="fa-solid fa-lock"></i>
                <input type="password" name="senha" placeholder="Sua senha" required>
            </div>
            
            <div class="form-options">
                <div class="remember-me">
                    <input type="checkbox" id="lembrar" name="lembrar">
                    <label for="lembrar">Lembrar de mim</label>
                </div>
                <a href="#" class="forgot-password">Esqueceu sua senha?</a>
            </div>
            
            <button type="submit" class="login-btn">
                <i class="fa-solid fa-right-to-bracket"></i> Entrar na conta
            </button>
            
            <div class="divider">Novo por aqui?</div>
            
            <div class="register-link">
                Não tem uma conta? <a href="criar_conta.jsp">Crie uma agora</a>
            </div>
            
            <%
                if ("1".equals(request.getParameter("erro"))) {
            %>
                <div class="erro">
                    <i class="fa-solid fa-triangle-exclamation"></i> Email ou senha inválidos. Por favor, tente novamente.
                </div>
            <%
                }
            %>
        </form>
    </div>
</div>

</body>
</html>