<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Pedido realizado | Loja Online</title>
    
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
            font-size: 80px;
            color: #27ae60;
            margin-bottom: 30px;
            animation: bounce 1s ease infinite alternate;
        }
        
        h2 {
            color: #8B572A;
            font-size: 32px;
            margin-bottom: 20px;
            font-weight: 700;
        }
        
        .success-message {
            color: #5a4a3f;
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 25px;
        }
        
        .status-badge {
            display: inline-block;
            background-color: #f0c674;
            color: #5a4a3f;
            padding: 10px 25px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 18px;
            margin: 15px 0 30px;
            border: 2px solid #e5b95c;
            animation: pulse 2s infinite;
        }
        
        .next-steps {
            background-color: #f9f7f2;
            border-radius: 10px;
            padding: 25px;
            margin: 30px 0;
            text-align: left;
        }
        
        .next-steps h3 {
            color: #8B572A;
            margin-bottom: 15px;
            font-size: 18px;
            display: flex;
            align-items: center;
            gap: 10px;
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
            padding-left: 30px;
            position: relative;
        }
        
        .next-steps li:before {
            content: "✓";
            position: absolute;
            left: 0;
            color: #27ae60;
            font-weight: bold;
            font-size: 16px;
        }
        
        .action-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
            flex-wrap: wrap;
        }
        
        .btn {
            padding: 16px 30px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s ease;
            min-width: 200px;
        }
        
        .btn-primary {
            background-color: #8B572A;
            color: white;
            border: none;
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
        }
        
        .btn-secondary:hover {
            background-color: #e5b95c;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(240, 198, 116, 0.25);
        }
        
        .order-info {
            background-color: #e8f4f8;
            border-radius: 10px;
            padding: 20px;
            margin: 20px 0;
            border-left: 4px solid #3498db;
        }
        
        .order-info p {
            margin: 8px 0;
            color: #2c3e50;
            font-size: 15px;
        }
        
        .order-info strong {
            color: #8B572A;
        }
        
        .support-info {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e0d6c9;
            color: #7a6a5f;
            font-size: 14px;
        }
        
        .support-info a {
            color: #8B572A;
            text-decoration: none;
            font-weight: 600;
        }
        
        .support-info a:hover {
            text-decoration: underline;
        }
        
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        
        @keyframes bounce {
            from { transform: translateY(0); }
            to { transform: translateY(-10px); }
        }
        
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .container {
                padding: 30px 20px;
            }
            
            .success-icon {
                font-size: 60px;
            }
            
            h2 {
                font-size: 26px;
            }
            
            .success-message {
                font-size: 16px;
            }
            
            .action-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                max-width: 300px;
            }
        }
        
        @media (max-width: 480px) {
            h2 {
                font-size: 22px;
            }
            
            .status-badge {
                font-size: 16px;
                padding: 8px 20px;
            }
            
            .next-steps {
                padding: 20px 15px;
            }
        }
    </style>
</head>
<body>

<div class="container">
    
    <div class="success-icon">
        <i class="fa-solid fa-circle-check"></i>
    </div>
    
    <h2>✅ Pedido realizado com sucesso!</h2>
    
    <p class="success-message">
        Obrigado pela sua compra na Loja Online. 
        Seu pedido foi registrado com sucesso e já está em processamento.
    </p>
    
    <div class="status-badge">
        <i class="fa-solid fa-clock"></i> Status: <b>PENDENTE</b>
    </div>
    

    
    <div class="action-buttons">
        <a href="${pageContext.request.contextPath}/admin/pedido" class="btn btn-primary">
            <i class="fa-solid fa-box"></i> Ver pedidos
        </a>
         
        
        <a href="home.jsp" class="btn btn-secondary">
            <i class="fa-solid fa-house"></i> Voltar à loja
        </a>
    </div>
    

    
</div>

</body>
</html>