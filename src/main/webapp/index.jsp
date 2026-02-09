<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Galaxy Gadgets - Каталог</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        :root {
            --primary-color: #1428a0;
            --secondary-color: #7e00c6;
            --accent-color: #00d2ff;
            --dark-bg: #0a0a12;
            --card-bg: #1a1a2e;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: linear-gradient(135deg, var(--dark-bg) 0%, #16213e 100%);
            color: #ffffff;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
        }

        .navbar {
            background: rgba(26, 26, 46, 0.95);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .navbar-brand {
            font-size: 1.8rem;
            font-weight: 700;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .hero-section {
            background: linear-gradient(135deg, rgba(20, 40, 160, 0.8) 0%, rgba(126, 0, 198, 0.8) 100%),
            url('https://images.unsplash.com/photo-1598327105666-5b89351aff97?w=1920');
            background-size: cover;
            background-position: center;
            padding: 100px 0;
            text-align: center;
            margin-bottom: 50px;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            margin-bottom: 20px;
            background: linear-gradient(90deg, #ffffff, var(--accent-color));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.3);
        }

        .hero-subtitle {
            font-size: 1.3rem;
            color: rgba(255, 255, 255, 0.9);
            max-width: 700px;
            margin: 0 auto 30px;
        }

        .category-filter {
            background: var(--card-bg);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        .category-btn {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: #ffffff;
            margin: 5px;
            transition: all 0.3s ease;
        }

        .category-btn:hover, .category-btn.active {
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            border-color: var(--accent-color);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 210, 255, 0.4);
        }

        .gadget-card {
            background: var(--card-bg);
            border-radius: 20px;
            overflow: hidden;
            margin-bottom: 30px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.1);
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        .gadget-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 40px rgba(0, 210, 255, 0.3);
            border-color: rgba(0, 210, 255, 0.3);
        }

        .gadget-image {
            height: 250px;
            background: linear-gradient(135deg, #1a1a2e 0%, #16213e 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            position: relative;
        }

        .gadget-image img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            transition: transform 0.5s ease;
        }

        .gadget-card:hover .gadget-image img {
            transform: scale(1.1);
        }

        .gadget-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            color: white;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 600;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.3);
        }

        .gadget-body {
            padding: 25px;
        }

        .gadget-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: #ffffff;
            margin-bottom: 10px;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .gadget-model {
            color: rgba(255, 255, 255, 0.6);
            font-size: 0.9rem;
            margin-bottom: 15px;
            font-family: 'Courier New', monospace;
        }

        .gadget-category {
            display: inline-block;
            background: rgba(20, 40, 160, 0.3);
            color: var(--accent-color);
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 0.85rem;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .gadget-price {
            font-size: 1.8rem;
            font-weight: 800;
            color: var(--accent-color);
            margin: 15px 0;
        }

        .gadget-price small {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.7);
            font-weight: 400;
        }

        .gadget-meta {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        .gadget-stock {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.7);
        }

        .in-stock {
            color: #00ff9d;
            font-weight: 600;
        }

        .out-of-stock {
            color: #ff4d4d;
            font-weight: 600;
        }

        .btn-primary {
            background: linear-gradient(90deg, var(--primary-color), var(--accent-color));
            border: none;
            padding: 10px 25px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 210, 255, 0.4);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 210, 255, 0.6);
        }

        .btn-outline {
            background: transparent;
            border: 2px solid var(--accent-color);
            color: var(--accent-color);
            padding: 10px 25px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-outline:hover {
            background: rgba(0, 210, 255, 0.1);
            transform: translateY(-2px);
        }

        .stats-bar {
            background: var(--card-bg);
            padding: 15px 0;
            text-align: center;
            margin-bottom: 40px;
            border-radius: 10px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.2);
        }

        .stat-item {
            display: inline-block;
            margin: 0 20px;
        }

        .stat-number {
            font-size: 1.8rem;
            font-weight: 800;
            color: var(--accent-color);
        }

        .stat-label {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.7);
        }

        .empty-state {
            text-align: center;
            padding: 80px 20px;
            background: var(--card-bg);
            border-radius: 20px;
            margin: 40px 0;
        }

        .empty-state i {
            font-size: 5rem;
            color: rgba(255, 255, 255, 0.2);
            margin-bottom: 20px;
        }

        .empty-state h3 {
            font-size: 1.8rem;
            color: #ffffff;
            margin-bottom: 10px;
        }

        .empty-state p {
            color: rgba(255, 255, 255, 0.6);
            max-width: 500px;
            margin: 0 auto;
        }

        .footer {
            background: rgba(10, 10, 18, 0.95);
            padding: 40px 0 20px;
            margin-top: 60px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .gadget-card {
                margin-bottom: 20px;
            }

            .stats-bar {
                flex-direction: column;
            }

            .stat-item {
                margin: 10px 0;
                display: block;
            }
        }
    </style>
</head>
<body>
<!-- Навигация -->
<nav class="navbar navbar-expand-lg navbar-dark sticky-top">
    <div class="container">
        <a class="navbar-brand" href="#">
            <i class="bi bi-phone"></i> Galaxy Gadgets
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav ms-auto">
                <li class="nav-item">
                    <a class="nav-link active" href="<%= request.getContextPath() %>/gadgets">Каталог</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#">О нас</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#">Контакты</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="#"><i class="bi bi-cart"></i> Корзина (0)</a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<!-- Герой секция -->
<section class="hero-section">
    <div class="container">
        <h1 class="hero-title">Galaxy Gadgets</h1>
        <p class="hero-subtitle">Официальный каталог новейших устройств Samsung Galaxy. Смартфоны, планшеты, часы и наушники премиум-класса.</p>
        <a href="#catalog" class="btn btn-primary btn-lg">
            <i class="bi bi-arrow-down-circle"></i> Посмотреть каталог
        </a>
    </div>
</section>

<!-- Статистика -->
<div class="container">
    <div class="stats-bar">
        <div class="stat-item">
            <div class="stat-number">
                <c:out value="${fn:length(gadgets)}"/>
            </div>
            <div class="stat-label">Устройств</div>
        </div>
        <div class="stat-item">
            <div class="stat-number">
                <c:set var="totalStock" value="0"/>
                <c:forEach var="gadget" items="${gadgets}">
                    <c:set var="totalStock" value="${totalStock + gadget.stockQuantity}"/>
                </c:forEach>
                <c:out value="${totalStock}"/>
            </div>
            <div class="stat-label">В наличии</div>
        </div>
        <div class="stat-item">
            <div class="stat-number">
                <c:set var="totalPrice" value="0"/>
                <c:forEach var="gadget" items="${gadgets}">
                    <c:set var="totalPrice" value="${totalPrice + gadget.price}"/>
                </c:forEach>
                <fmt:formatNumber value="${totalPrice}" pattern="#,###"/>$
            </div>
            <div class="stat-label">Общая стоимость</div>
        </div>
    </div>
</div>

<!-- Фильтры по категориям -->
<div class="container">
    <div class="category-filter">
        <h5 class="text-white mb-3"><i class="bi bi-funnel"></i> Фильтр по категориям:</h5>
        <div>
            <a href="<%= request.getContextPath() %>/gadgets" class="btn category-btn <c:if test="${param.category == null}">active</c:if>">
                Все категории
            </a>
            <c:set var="categories" value="${pageScope.categories}"/>
            <c:if test="${categories != null}">
                <c:forEach var="category" items="${categories}">
                    <a href="<%= request.getContextPath() %>/gadgets?category=${category.id}"
                       class="btn category-btn <c:if test="${param.category == category.id}">active</c:if>">
                            ${category.name}
                    </a>
                </c:forEach>
            </c:if>
        </div>
    </div>
</div>

<!-- Каталог гаджетов -->
<section id="catalog" class="py-5">
    <div class="container">
        <c:if test="${empty gadgets}">
            <div class="empty-state">
                <i class="bi bi-inbox"></i>
                <h3>Гаджеты не найдены</h3>
                <p>К сожалению, в данный момент нет доступных гаджетов. Попробуйте изменить фильтры или проверьте позже.</p>
                <a href="<%= request.getContextPath() %>/gadgets" class="btn btn-outline mt-3">
                    <i class="bi bi-arrow-left"></i> Вернуться к каталогу
                </a>
            </div>
        </c:if>

        <c:if test="${not empty gadgets}">
            <div class="row g-4">
                <c:forEach var="gadget" items="${gadgets}">
                    <div class="col-md-6 col-lg-4">
                        <div class="gadget-card">
                            <div class="gadget-image">
                                <c:choose>
                                    <c:when test="${not empty gadget.images && not empty gadget.images[0]}">
                                        <img src="${gadget.images[0].imageUrl}" alt="${gadget.name}">
                                    </c:when>
                                    <c:otherwise>
                                        <div style="color: rgba(255,255,255,0.3); font-size: 3rem;">
                                            <i class="bi bi-phone"></i>
                                        </div>
                                    </c:otherwise>
                                </c:choose>
                                <c:if test="${gadget.isAvailable}">
                                    <span class="gadget-badge">В наличии</span>
                                </c:if>
                            </div>

                            <div class="gadget-body">
                                <h3 class="gadget-title">${gadget.name}</h3>
                                <div class="gadget-model">${gadget.model}</div>

                                <c:if test="${not empty gadget.category}">
                                        <span class="gadget-category">
                                            <i class="bi bi-tags"></i> ${gadget.category.name}
                                        </span>
                                </c:if>

                                <div class="gadget-price">
                                    <fmt:formatNumber value="${gadget.price}" pattern="#,###.00"/>
                                    <small>${gadget.currency}</small>
                                </div>

                                <c:if test="${not empty gadget.releaseDate}">
                                    <div class="text-muted small mb-3">
                                        <i class="bi bi-calendar"></i>
                                        <fmt:formatDate value="${gadget.releaseDate}" pattern="dd.MM.yyyy"/>
                                    </div>
                                </c:if>

                                <div class="gadget-meta">
                                    <div class="gadget-stock">
                                        <c:choose>
                                            <c:when test="${gadget.isAvailable}">
                                                    <span class="in-stock">
                                                        <i class="bi bi-check-circle"></i> В наличии
                                                    </span>
                                                <div class="mt-1">${gadget.stockQuantity} шт.</div>
                                            </c:when>
                                            <c:otherwise>
                                                    <span class="out-of-stock">
                                                        <i class="bi bi-x-circle"></i> Нет в наличии
                                                    </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div>
                                        <a href="<%= request.getContextPath() %>/gadget?id=${gadget.id}"
                                           class="btn btn-outline">
                                            <i class="bi bi-eye"></i> Подробнее
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:if>
    </div>
</section>

<!-- Футер -->
<footer class="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="bi bi-phone"></i> Galaxy Gadgets</h5>
                <p class="text-muted mt-3">
                    Официальный каталог устройств Samsung Galaxy. Только оригинальная продукция и лучшие цены.
                </p>
            </div>
            <div class="col-md-3">
                <h6 class="text-white">Категории</h6>
                <ul class="list-unstyled text-muted mt-3">
                    <li><i class="bi bi-chevron-right"></i> Смартфоны</li>
                    <li><i class="bi bi-chevron-right"></i> Планшеты</li>
                    <li><i class="bi bi-chevron-right"></i> Часы</li>
                    <li><i class="bi bi-chevron-right"></i> Наушники</li>
                </ul>
            </div>
            <div class="col-md-3">
                <h6 class="text-white">Контакты</h6>
                <ul class="list-unstyled text-muted mt-3">
                    <li><i class="bi bi-envelope"></i> info@galaxygadgets.com</li>
                    <li><i class="bi bi-telephone"></i> +7 (XXX) XXX-XX-XX</li>
                    <li><i class="bi bi-geo-alt"></i> Россия, Москва</li>
                </ul>
            </div>
        </div>
        <hr class="bg-secondary mt-4">
        <div class="text-center text-muted">
            <p class="mb-0">&copy; 2026 Galaxy Gadgets. Все права защищены.</p>
        </div>
    </div>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>