<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Biblioteca Online | Página Inicial</title>
    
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
            color: #5a4a3f;
            line-height: 1.6;
        }
        
        /* Header e Navegação */
        .header {
            background-color: #fff;
            box-shadow: 0 2px 15px rgba(139, 87, 42, 0.08);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        
        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 70px;
        }
        
        .logo {
            display: flex;
            align-items: center;
            text-decoration: none;
        }
        
        .logo i {
            font-size: 28px;
            color: #8B572A;
            margin-right: 10px;
        }
        
        .logo-text {
            font-size: 24px;
            font-weight: 700;
            color: #8B572A;
        }
        
        .nav-links {
            display: flex;
            list-style: none;
            gap: 30px;
        }
        
        .nav-links a {
            text-decoration: none;
            color: #5a4a3f;
            font-weight: 500;
            transition: color 0.3s;
            position: relative;
        }
        
        .nav-links a:hover {
            color: #8B572A;
        }
        
        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background-color: #8B572A;
            transition: width 0.3s;
        }
        
        .nav-links a:hover::after {
            width: 100%;
        }
        
        .nav-actions {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .nav-icon {
            font-size: 20px;
            color: #5a4a3f;
            transition: color 0.3s;
            cursor: pointer;
        }
        
        .nav-icon:hover {
            color: #8B572A;
        }
        
        .login-btn {
            background-color: #8B572A;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .login-btn:hover {
            background-color: #6b4220;
            transform: translateY(-2px);
        }
        
        /* Hero Section */
        .hero {
            background: linear-gradient(rgba(32, 28, 25, 0.85), rgba(32,28,25,0.7)),
                        url('https://images.unsplash.com/photo-1519681393784-d120267933ba?ixlib=rb-4.0.3&auto=format&fit=crop&w=1350&q=80');
            background-size: cover;
            background-position: center;
            color: white;
            padding: 100px 20px;
            text-align: center;
        }
        
        .hero-content {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .hero h1 {
            font-size: 48px;
            margin-bottom: 20px;
            color: white;
        }
        
        .hero p {
            font-size: 18px;
            margin-bottom: 30px;
            opacity: 0.95;
        }
        
        .hero-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
        }
        
        .btn-primary {
            background-color: #f0c674;
            color: #5a4a3f;
            border: none;
            padding: 15px 30px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-primary:hover {
            background-color: #e5b95c;
            transform: translateY(-2px);
        }
        
        .btn-secondary {
            background-color: transparent;
            color: white;
            border: 2px solid white;
            padding: 15px 30px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-decoration: none;
            display: inline-block;
        }
        
        .btn-secondary:hover {
            background-color: white;
            color: #8B572A;
        }
        
        /* Categorias */
        .categories {
            max-width: 1200px;
            margin: 60px auto;
            padding: 0 20px;
        }
        
        .section-title {
            text-align: center;
            margin-bottom: 40px;
            color: #8B572A;
            font-size: 32px;
        }
        
        .category-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }
        
        .category-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(139, 87, 42, 0.1);
            transition: transform 0.3s, box-shadow 0.3s;
        }
        
        .category-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(139, 87, 42, 0.15);
        }
        
        .category-img {
            height: 180px;
            background-color: #f0e6d6;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #8B572A;
            font-size: 48px;
        }
        
        .category-info {
            padding: 20px;
            text-align: center;
        }
        
        .category-info h3 {
            color: #5a4a3f;
            margin-bottom: 10px;
        }
        
        .category-info p {
            color: #7a6a5f;
            font-size: 14px;
        }
        
        /* Destaques */
        .featured {
            max-width: 1200px;
            margin: 60px auto;
            padding: 0 20px;
        }
        
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 30px;
        }
        
        .product-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(139, 87, 42, 0.1);
            transition: transform 0.3s;
        }
        
        .product-card:hover {
            transform: translateY(-5px);
        }
        
        .product-img {
            height: 200px;
            background-color: #f0e6d6;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #8B572A;
            font-size: 48px;
        }
        
        .product-info {
            padding: 20px;
        }
        
        .product-price {
            color: #8B572A;
            font-size: 20px;
            font-weight: 700;
            margin: 10px 0;
        }
        
        .product-rating {
            color: #f0c674;
            margin: 10px 0;
        }
        
        .add-to-cart {
            background-color: #8B572A;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s;
            width: 100%;
            font-weight: 600;
        }
        
        .add-to-cart:hover {
            background-color: #6b4220;
        }
        
        /* Footer */
        .footer {
            background-color: #5a4a3f;
            color: #f0e6d6;
            padding: 60px 20px 30px;
            margin-top: 60px;
        }
        
        .footer-content {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 40px;
        }
        
        .footer-section h3 {
            color: #f0c674;
            margin-bottom: 20px;
            font-size: 18px;
        }
        
        .footer-links {
            list-style: none;
        }
        
        .footer-links li {
            margin-bottom: 10px;
        }
        
        .footer-links a {
            color: #f0e6d6;
            text-decoration: none;
            transition: color 0.3s;
        }
        
        .footer-links a:hover {
            color: #f0c674;
        }
        
        .copyright {
            text-align: center;
            margin-top: 40px;
            padding-top: 20px;
            border-top: 1px solid rgba(240, 230, 214, 0.2);
            color: rgba(240, 230, 214, 0.7);
            font-size: 14px;
        }
        
        /* Responsividade */
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                height: auto;
                padding: 15px 20px;
            }
            
            .nav-links {
                margin: 15px 0;
                gap: 15px;
            }
            
            .hero h1 {
                font-size: 36px;
            }
            
            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn-primary, .btn-secondary {
                width: 100%;
                max-width: 300px;
            }
        }
        
        @media (max-width: 480px) {
            .nav-links {
                flex-direction: column;
                align-items: center;
                gap: 10px;
            }
            
            .hero {
                padding: 60px 20px;
            }
            
            .hero h1 {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>

    <!-- Header -->
    <header class="header">
        <div class="nav-container">
            <a href="${pageContext.request.contextPath}/" class="logo">
                <i class="fa-solid fa-book"></i>
                <span class="logo-text">Biblioteca Online</span>
            </a>
            
            <ul class="nav-links">
                <li><a href="#home">Início</a></li>
                <li><a href="${pageContext.request.contextPath}/produto/listar_1">Catálogo</a></li>
                <li><a href="${pageContext.request.contextPath}/meus_pedidos">Meus Pedidos</a></li>
                <li><a href="${pageContext.request.contextPath}/home_cliente.jsp">Meus Livros</a></li>
            </ul>
            
            <div class="nav-actions">
                <a href="login.jsp" class="login-btn">Entrar</a>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero" id="home">
        <div class="hero-content">
            <h1>Bem-vindo à Biblioteca Online</h1>
            <p>Explore nosso catálogo de livros, leia online seus títulos comprados ou faça download após a compra. Milhares de títulos à sua disposição.</p>
            <div class="hero-buttons">
                <a href="${pageContext.request.contextPath}/produto/listar_1" class="btn-primary">Explorar Catálogo</a>
                <a href="${pageContext.request.contextPath}/meus_pedidos" class="btn-secondary">Meus Pedidos</a>
            </div>
        </div>
    </section>

    <!-- Categorias -->
    <section class="categories" id="categorias">
        <h2 class="section-title">Categorias em Destaque</h2>
        <div class="category-grid">
            <div class="category-card">
                <div class="category-img">
                    <i class="fa-solid fa-book-open"></i>
                </div>
                <div class="category-info">
                    <h3>Ficção</h3>
                    <p>Romances, contos e literatura contemporânea</p>
                </div>
            </div>

            <div class="category-card">
                <div class="category-img">
                    <i class="fa-solid fa-flask-vial"></i>
                </div>
                <div class="category-info">
                    <h3>Ciência</h3>
                    <p>Divulgação científica e obras acadêmicas</p>
                </div>
            </div>

            <div class="category-card">
                <div class="category-img">
                    <i class="fa-solid fa-hat-wizard"></i>
                </div>
                <div class="category-info">
                    <h3>Fantasia</h3>
                    <p>Aventuras, mundos imaginários e séries épicas</p>
                </div>
            </div>

            <div class="category-card">
                <div class="category-img">
                    <i class="fa-solid fa-child"></i>
                </div>
                <div class="category-info">
                    <h3>Infantojuvenil</h3>
                    <p>Livros para crianças e jovens leitores</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Produtos em Destaque removidos -->

    <!-- Footer -->
    <footer class="footer">
        <div class="footer-content">
            <div class="footer-section">
                <h3>Loja Online</h3>
                <p>Sua loja virtual completa com os melhores produtos e preços.</p>
                <div style="margin-top: 20px;">
                    <i class="fa-brands fa-facebook nav-icon" style="margin-right: 10px;"></i>
                    <i class="fa-brands fa-instagram nav-icon" style="margin-right: 10px;"></i>
                    <i class="fa-brands fa-twitter nav-icon"></i>
                </div>
            </div>
            
            <div class="footer-section">
                <h3>Links Rápidos</h3>
                <ul class="footer-links">
                    <li><a href="#home">Início</a></li>
                    <li><a href="#categorias">Categorias</a></li>
                    <li><a href="#produtos">Produtos</a></li>
                    <li><a href="#ofertas">Ofertas</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3>Ajuda</h3>
                <ul class="footer-links">
                    <li><a href="#">Central de Ajuda</a></li>
                    <li><a href="#">Política de Privacidade</a></li>
                    <li><a href="#">Termos de Uso</a></li>
                    <li><a href="#">Trocas e Devoluções</a></li>
                </ul>
            </div>
            
            <div class="footer-section">
                <h3>Contato</h3>
                <ul class="footer-links">
                    <li><i class="fa-solid fa-phone"></i> (+244) 944016458</li>
                    <li><i class="fa-solid fa-envelope"></i> biblioteca@ugs.com</li>
                    <li><i class="fa-solid fa-location-dot"></i> Luanda, Angola</li>
                </ul>
            </div>
        </div>
        
        <div class="copyright">
            &copy; 2026 Loja Online. Todos os direitos reservados.
        </div>
    </footer>

    <script>
        // Smooth scroll para links internos
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const targetId = this.getAttribute('href');
                if(targetId === '#') return;
                
                const targetElement = document.querySelector(targetId);
                if(targetElement) {
                    window.scrollTo({
                        top: targetElement.offsetTop - 70,
                        behavior: 'smooth'
                    });
                }
            });
        });
        
       
        
    </script>

</body>
</html>