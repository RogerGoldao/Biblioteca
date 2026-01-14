<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Cadastro Realizado | Loja Online</title>
    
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
        
        .success-container {
            max-width: 600px;
            width: 100%;
            background-color: white;
            border-radius: 15px;
            padding: 50px;
            text-align: center;
            box-shadow: 0 15px 40px rgba(139, 87, 42, 0.15);
            animation: fadeIn 0.8s ease;
        }
        
        .success-icon {
            font-size: 100px;
            color: #27ae60;
            margin-bottom: 30px;
            animation: bounce 1s ease infinite alternate;
        }
        
        .success-title {
            color: #8B572A;
            font-size: 36px;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .success-message {
            color: #5a4a3f;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 40px;
        }
        
        .next-steps {
            background-color: #f9f7f2;
            border-radius: 10px;
            padding: 25px;
            margin-bottom: 40px;
            text-align: left;
        }
        
        .next-steps h3 {
            color: #8B572A;
            margin-bottom: 15px;
            font-size: 20px;
        }
        
        .next-steps ul {
            list-style-type: none;
            padding-left: 0;
        }
        
        .next-steps li {
            display: flex;
            align-items: center;
            margin-bottom: 12px;
            color: #5a4a3f;
        }
        
        .next-steps i {
            color: #27ae60;
            margin-right: 10px;
            font-size: 16px;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }
        
        .btn-primary {
            background-color: #8B572A;
            color: white;
            border: none;
            padding: 18px 35px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .btn-primary:hover {
            background-color: #6b4220;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(139, 87, 42, 0.25);
        }
        
        .btn-secondary {
            background-color: #f0c674;
            color: #5a4a3f;
            border: none;
            padding: 18px 35px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }
        
        .btn-secondary:hover {
            background-color: #e5b95c;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(240, 198, 116, 0.25);
        }
        
        .countdown {
            margin-top: 25px;
            color: #7a6a5f;
            font-size: 14px;
        }
        
        #countdownTimer {
            font-weight: 700;
            color: #8B572A;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes bounce {
            from { transform: translateY(0); }
            to { transform: translateY(-10px); }
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .success-container {
                padding: 30px 20px;
            }
            
            .success-icon {
                font-size: 70px;
            }
            
            .success-title {
                font-size: 28px;
            }
            
            .success-message {
                font-size: 16px;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn-primary, .btn-secondary {
                width: 100%;
            }
        }
        
        @media (max-width: 480px) {
            .success-title {
                font-size: 24px;
            }
            
            .next-steps {
                padding: 20px 15px;
            }
        }
    </style>
</head>
<body>

<div class="success-container">
    <div class="success-icon">
        <i class="fa-solid fa-circle-check"></i>
    </div>
    
    <h1 class="success-title">Cadastro Realizado com Sucesso!</h1>
    
    <p class="success-message">
        Parabéns! Sua conta foi criada com sucesso na Loja Online.
        Agora você tem acesso a todos os nossos produtos e ofertas exclusivas.
    </p>
    
 
    
    <div class="action-buttons">
        <a href="${pageContext.request.contextPath}/login.jsp" class="btn-primary">
            <i class="fa-solid fa-right-to-bracket"></i> Fazer Login
        </a>
        
        
    </div>
    
    <div class="countdown">
        <p>Redirecionando para a página de login em <span id="countdownTimer">10</span> segundos...</p>
    </div>
</div>

<script>
    // Contagem regressiva para redirecionamento
    let countdown = 10;
    const countdownElement = document.getElementById('countdownTimer');
    const countdownInterval = setInterval(() => {
        countdown--;
        countdownElement.textContent = countdown;
        
        if (countdown <= 0) {
            clearInterval(countdownInterval);
            window.location.href = '${pageContext.request.contextPath}/login.jsp';
        }
    }, 1000);
    
    // Cancelar redirecionamento automático se o usuário clicar em qualquer botão
    document.querySelectorAll('.btn-primary, .btn-secondary').forEach(button => {
        button.addEventListener('click', () => {
            clearInterval(countdownInterval);
            document.querySelector('.countdown').style.display = 'none';
        });
    });
</script>

</body>
</html>