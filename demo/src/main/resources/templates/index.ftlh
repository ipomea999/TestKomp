<!DOCTYPE html>
<html lang="ru">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Панель управления сборками ПК</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Roboto:ital,wght@0,100..900;1,100..900&display=swap"
        rel="stylesheet">

    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">

    <style>
        body {
            font-family: 'Roboto', sans-serif;
        }
        .search {
            border-radius: 4px;
        }
        .navbar-brand img {
            max-height: 40px;
        }
        .order-components-list {
            padding-left: 1.2rem;
            font-size: 0.95rem;
        }
        .component-img {
            max-height: 80px;
            object-fit: contain;
        }
    </style>
</head>

<body>
    <header class="mb-3">
        <nav class="navbar navbar-expand-lg bg-light py-3">
            <div class="container">
                <a class="navbar-brand fw-bold text-success fs-3" href="/">PC-CRM</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav"
                    aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-lg-auto fw-medium ">
                        <li class="nav-item">
                            <a class="nav-link" href="#catalog">Комплектующие</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#orders">Список заказов</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#order-form">Оформить заказ</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>
    </header>

    <div class="container">
        <div class="row row-cols-1 row-cols-xl-2 mb-5 align-items-center">
            <div class="col">
                <h1 class="fs-1 fw-bold">Сборка <span class="text-success">компьютеров и комплектующие</span> в один клик</h1>
                <p>Наш инженерный центр подбора комплектующих предлагает решения любой сложности — от офисных систем до высокопроизводительных игровых станций и рабочих мест разработчиков. Мы тщательно проверяем каждую деталь на совместимость. Соберите конфигурацию мечты онлайн прямо сейчас.</p>
                <a href="#order-form" class="btn btn-success fs-4 mt-2 mb-4 px-sm-5">Перейти к сборке</a>
            </div>
            <div class="col text-center">
                <div class="bg-success text-white py-5 px-3 rounded-3 shadow-sm">
                    <h2 class="display-4 fw-bold">PC BUILD</h2>
                    <p class="mb-0">Профессиональный конфигуратор системных блоков</p>
                </div>
            </div>
        </div>

        <h2 id="catalog" class="fw-medium fs-1">Доступные <span class="text-success">детали на складе</span></h2>
        <p class="my-3">Выберите необходимые комплектующие из каталога для последующей сборки компьютера.</p>

        <div class="row gy-4 row-cols-1 row-cols-lg-2 row-cols-xl-4 mb-5">
            <#list components as comp>
                <div class="col">
                    <div class="card h-100 border border-dark-subtle shadow-sm">
                        <div class="card-body p-3 d-flex flex-column">
                            <div class="bg-light text-center py-2 rounded mb-2 d-flex align-items-center justify-content-center" style="height: 100px;">
                                <#if comp.category == "GPU">
                                    <img src="/photo/gpu.jpg" alt="GPU" class="img-fluid component-img">
                                <#elseif comp.category == "CPU">
                                    <img src="/photo/cpu.jpg" alt="CPU" class="img-fluid component-img">
                                <#elseif comp.category == "RAM">
                                    <img src="/photo/ram.jpg" alt="RAM" class="img-fluid component-img">
                                <#else>
                                    <img src="/photo/ssd.webp" alt="SSD" class="img-fluid component-img">
                                </#if>
                            </div>
                            <span class="badge bg-success-subtle text-success align-self-start mb-2">${comp.category}</span>
                            <p class="card-text fw-medium fs-5 mt-1">${comp.name}</p>

                            <div class="mt-auto pt-3">
                                <div class="d-flex justify-content-between align-items-center mb-3">
                                    <span class="fw-bold fs-5 text-success">${comp.price} сом</span>
                                    <span class="text-muted small">Остаток:
                                        <#if comp.stock gt 0>
                                            <strong>${comp.stock} шт.</strong>
                                        <#else>
                                            <span class="text-danger fw-bold">Нет</span>
                                        </#if>
                                    </span>
                                </div>
                                <a href="#order-form" class="btn btn-success w-100 py-2">Выбрать для сборки</a>
                            </div>
                        </div>
                    </div>
                </div>
            </#list>
        </div>

        <h3 id="orders" class="fs-1 fw-bold mb-4">Активные <span class="text-success">заказы</span></h3>
        <div class="row row-cols-1 row-cols-lg-2 g-4 mb-5">
            <#if orders?size == 0>
                <div class="col-12">
                    <p class="text-muted">Активных заказов на сборку в данный момент нет.</p>
                </div>
            <#else>
                <#list orders as order>
                    <div class="col">
                        <div class="card h-100 border border-dark-subtle">
                            <div class="card-body p-4 d-flex flex-column">
                                <div class="d-flex justify-content-between align-items-start mb-2">
                                    <h4 class="card-title fw-bold mb-0">Заказ #${order.id}</h4>
                                    <span class="badge bg-dark px-3 py-2 fs-6">${order.status}</span>
                                </div>
                                <p class="mb-1"><strong>Клиент:</strong> ${order.customerName}</p>
                                <p class="mb-1"><strong>Контакты:</strong> ${order.customerPhone} <#if order.customerEmail?? && order.customerEmail != "">| ${order.customerEmail}</#if></p>

                                <#if order.comment?? && order.comment != "">
                                    <p class="mb-1 text-muted"><strong>Комментарий:</strong> <em>${order.comment}</em></p>
                                </#if>

                                <div class="mt-3">
                                    <p class="mb-1 fw-semibold">Выбранные комплектующие:</p>
                                    <ul class="order-components-list text-secondary">
                                        <#list order.components as comp>
                                            <li>${comp.name} (${comp.price} сом)</li>
                                        </#list>
                                    </ul>
                                </div>

                                <div class="mt-auto pt-3 border-top d-flex justify-content-between align-items-center">
                                    <span class="fs-5 fw-bold text-success">${order.totalPrice} сом</span>

                                    <form action="/orders/${order.id}/status" method="POST" class="d-flex align-items-center">
                                        <select name="status" class="form-select form-select-sm me-2 border-dark-subtle" style="width: auto;">
                                            <#list statuses as st>
                                                <option value="${st}" <#if order.status == st>selected</#if>>${st}</option>
                                            </#list>
                                        </select>
                                        <button type="submit" class="btn btn-success btn-sm px-3">Обновить</button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </div>
                </#list>
            </#if>
        </div>
    </div>

    <div class="bg-success" id="order-form">
        <div class="container">
            <div class="d-flex justify-content-center pt-5 pb-5">
                <div class="col-12 col-lg-8">
                    <h3 class="text-white text-opacity-75 fs-1 fw-bold">Оформить сборку ПК</h3>
                    <p class="text-white text-opacity-75 mb-4">Укажите ваши контактные данные, выберите необходимые детали из списка ниже и оставьте комментарий мастеру. Мы перезвоним вам в кратчайшие сроки для подтверждения сборки.</p>

                    <form action="/orders/create" method="POST">
                        <div class="row mb-4">
                            <div class="col-12 col-md-6 mb-3 mb-md-0">
                                <input type="text" name="customerName" class="form-control mb-3 p-2 search"
                                    placeholder="Как к вам обращаться? (ФИО)" required>
                                <input type="tel" name="customerPhone" class="form-control mb-3 p-2 search"
                                    placeholder="Телефон" required>
                                <input type="email" name="customerEmail" class="form-control p-2 search"
                                    placeholder="Email">
                            </div>
                            <div class="col-12 col-md-6 d-flex">
                                <textarea name="comment" class="form-control search" placeholder="Опишите ваши пожелания к сборке (например: кабель-менеджмент, установка ОС...)" style="min-height: 140px;"></textarea>
                            </div>
                        </div>

                        <div class="mb-5 text-white">
                            <h5 class="mb-3 text-white text-opacity-90 fw-bold">Выберите комплектующие:</h5>
                            <div class="row row-cols-1 row-cols-md-2 gy-2">
                                <#list components as comp>
                                    <div class="col">
                                        <div class="form-check">
                                            <input class="form-check-input" type="checkbox" name="componentIds" value="${comp.id}" id="form_comp_${comp.id}" <#if comp.stock lte 0>disabled</#if>>
                                            <label class="form-check-label text-white-50" for="form_comp_${comp.id}">
                                                ${comp.name} (${comp.price} сом)
                                                <#if comp.stock lte 0><span class="text-danger fw-bold">(нет на складе)</span></#if>
                                            </label>
                                        </div>
                                    </div>
                                </#list>
                            </div>
                        </div>

                        <div class="row mb-4 align-items-center">
                            <div class="col-12 col-md-6 mb-3 mb-md-0">
                                <button type="submit" class="btn btn-dark w-100 p-2 fs-5">Отправить заказ</button>
                            </div>
                            <div class="col-12 col-md-6">
                                <p class="agreement text-white lh-sm mb-0 opacity-75" style="font-size: 0.85rem;">Нажимая кнопку, я даю согласие на обработку персональных данных, в соответствии с Политикой, и соглашаюсь с Правилами</p>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <footer class="bg-dark">
        <div class="container">
            <div class="row justify-content-center justify-content-md-between py-5 text-white-50" style="font-size: 0.9rem;">
                <div class="col-12 col-md-5 mb-3 mb-md-0">
                    &copy; pc-crm 2026. Панель управления процессами сборки, учета комплектующих и ведения заказов.
                </div>
                <div class="col-12 col-md-4 d-flex flex-column flex-lg-row justify-content-between align-items-md-end align-items-lg-center">
                    <a href="#" class="text-white-50 text-decoration-none mb-2 mb-lg-0 me-lg-3">Пользовательское соглашение</a>
                    <a href="#" class="text-white-50 text-decoration-none">Руководство пользователя</a>
                </div>
            </div>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>

</html>