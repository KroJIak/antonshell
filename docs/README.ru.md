<p align="right">
  <a href="../README.md"><img alt="English" src="https://img.shields.io/badge/English-111111?style=for-the-badge&logo=googletranslate&logoColor=white"></a>
  <img alt="Русский" src="https://img.shields.io/badge/%D0%A0%D1%83%D1%81%D1%81%D0%BA%D0%B8%D0%B9-c2410c?style=for-the-badge&logo=googletranslate&logoColor=white">
</p>

<p align="center">
  <br>
  <img src="./assets/banner.ru.png" alt="Anton Shell — платформа каталога одежды из множества источников" width="100%">
</p>

<p align="center">
  <strong>Каталог одежды из множества источников. Одна витрина. Одна панель управления.</strong>
</p>

<p align="center">
  <img alt="FastAPI" src="https://img.shields.io/badge/backend-FastAPI-009688?style=for-the-badge&logo=fastapi&logoColor=white">
  <img alt="React" src="https://img.shields.io/badge/frontend-React%20%2B%20TypeScript-3178c6?style=for-the-badge&logo=react&logoColor=white">
  <img alt="PostgreSQL" src="https://img.shields.io/badge/database-PostgreSQL-4169e1?style=for-the-badge&logo=postgresql&logoColor=white">
  <img alt="Redis" src="https://img.shields.io/badge/runtime-Redis-dc382d?style=for-the-badge&logo=redis&logoColor=white">
  <img alt="Docker Compose" src="https://img.shields.io/badge/deploy-Docker%20Compose-2496ed?style=for-the-badge&logo=docker&logoColor=white">
  <img alt="Коммерческий проект" src="https://img.shields.io/badge/%D0%BA%D0%BE%D0%BC%D0%BC%D0%B5%D1%80%D1%87%D0%B5%D1%81%D0%BA%D0%B8%D0%B9-%D0%BF%D1%80%D0%BE%D0%B5%D0%BA%D1%82%20%D0%BD%D0%B0%20%D0%B7%D0%B0%D0%BA%D0%B0%D0%B7-111111?style=for-the-badge">
  <img alt="Закрытый код" src="https://img.shields.io/badge/%D0%B8%D1%81%D1%85%D0%BE%D0%B4%D0%BD%D0%B8%D0%BA%D0%B8-%D0%BF%D1%80%D0%B8%D0%B2%D0%B0%D1%82%D0%BD%D1%8B%D0%B5%20%D0%BC%D0%BE%D0%B4%D1%83%D0%BB%D0%B8-111111?style=for-the-badge">
</p>

<p align="center">
  <a href="#что-это">Что это</a> •
  <a href="#галерея">Галерея</a> •
  <a href="#функционал">Функционал</a> •
  <a href="#архитектура">Архитектура</a> •
  <a href="#модули">Модули</a> •
  <a href="#живой-продукт">Живой продукт</a> •
  <a href="#контекст">Контекст</a>
</p>

> [!NOTE]
> Коммерческий проект, выполненный на заказ. Исходный код находится в приватных модулях; этот публичный репозиторий — продуктовая и инженерная витрина проекта.

<div align="center">
<table align="center">
  <tr>
    <td align="center"><strong>28</strong><br>источников</td>
    <td align="center"><strong>25k+</strong><br>товаров</td>
    <td align="center"><strong>931</strong><br>дизайнер</td>
    <td align="center"><strong>148k+</strong><br>изображений источников</td>
    <td align="center"><strong>10</strong><br>разделов админки</td>
  </tr>
</table>
</div>

## Что это

**Anton Shell** — платформа каталога одежды из множества источников для курируемой витрины. Она собирает товары из внешних интернет-магазинов, приводит их к единой модели каталога и даёт оператору полноценную панель управления для мерчандайзинга, ценообразования и контента.

Платформа покрывает весь путь:

- **Синхронизация источников** — адаптеры парсера собирают листинги, варианты, цены, изображения и описания из внешних магазинов; задачи синхронизации передают прогресс и результаты обратно в backend.
- **Курирование каталога** — товары, листинги источников, ручное представление, варианты, изображения, дизайнеры, фильтры и кастомные каталоги хранятся отдельными слоями.
- **Дедупликация** — пары кандидатов оцениваются по дизайнеру, названию, цене, handle и SKU-сигналам; оператор объединяет или отклоняет пары и может отменить решение.
- **Цены и вес** — настраиваемая рублёвая формула использует курсы Bybit USDT/RUB, тарифы доставки поставщиков, таможню, комиссии, налоги, наценку и округление; правила веса заполняют отсутствующий вес по ключевым словам в названии.
- **Витрина** — каталог с фильтрами и сортировкой, карточки товаров, дизайнеры, расчёт корзины, страницы «Обо мне» и «Вопросы», редактируемые блоки контента и опциональный пароль сайта.
- **Админ-панель** — 10 разделов: товары, дедупликация, структура витрины, дизайнеры, источники, ценообразование, платежи, вес, контент и безопасность.

## Галерея

<p align="center"><sub>Витрина</sub></p>

<table>
  <tr>
    <td colspan="2">
      <img src="./assets/site-home.png" alt="Главная страница витрины Anton Shell" width="100%">
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">Главная витрины: журнальная вёрстка, подборки и навигация</td>
  </tr>
  <tr>
    <td>
      <img src="./assets/site-catalog.png" alt="Каталог витрины с фильтрами" width="100%">
    </td>
    <td>
      <img src="./assets/site-product.png" alt="Карточка товара на витрине" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Каталог: фильтры по разделу, дизайнеру, полу и наличию</td>
    <td align="center">Карточка товара: галерея, варианты, цена и наличие</td>
  </tr>
  <tr>
    <td>
      <img src="./assets/site-designers.png" alt="Каталог дизайнеров на витрине" width="100%">
    </td>
    <td>
      <img src="./assets/site-cart.png" alt="Корзина на витрине" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Дизайнеры с поиском и алфавитной навигацией</td>
    <td align="center">Корзина с расчётом стоимости</td>
  </tr>
  <tr>
    <td colspan="2">
      <img src="./assets/site-about.png" alt="Страница «Обо мне»" width="100%">
    </td>
  </tr>
  <tr>
    <td colspan="2" align="center">Страница «Обо мне» с редактируемым контентом</td>
  </tr>
</table>

<p align="center"><sub>Админ-панель</sub></p>

<table>
  <tr>
    <td>
      <img src="./assets/admin-products.png" alt="Список товаров в админке" width="100%">
    </td>
    <td>
      <img src="./assets/admin-product-card.png" alt="Карточка товара в админке" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Товары в админке: таблица/сетка, фильтры, массовые действия и бейджи NEW/AGAIN</td>
    <td align="center">Редактор товара: ручное представление, цена, вес, варианты и изображения</td>
  </tr>
  <tr>
    <td>
      <img src="./assets/admin-sources.png" alt="Источники и синхронизация в админке" width="100%">
    </td>
    <td>
      <img src="./assets/admin-dedup.png" alt="Дедупликация в админке" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Источники: реестр, управление синхронизацией, политика отображения и здоровье</td>
    <td align="center">Дедупликация: пары кандидатов, оценки, merge/reject и история решений</td>
  </tr>
  <tr>
    <td>
      <img src="./assets/admin-designers.png" alt="Дизайнеры и бренды в админке" width="100%">
    </td>
    <td>
      <img src="./assets/admin-pricing.png" alt="Ценообразование в админке" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Дизайнеры: маппинг брендов источников, объединение, переименование и видимость</td>
    <td align="center">Цены: формула, курсы, поставщики и таблицы тарифов доставки</td>
  </tr>
  <tr>
    <td>
      <img src="./assets/admin-weight.png" alt="Правила веса в админке" width="100%">
    </td>
    <td>
      <img src="./assets/admin-content.png" alt="Контент и витрина в админке" width="100%">
    </td>
  </tr>
  <tr>
    <td align="center">Вес: правила по ключевым словам, отсутствующий вес и пересчёт</td>
    <td align="center">Контент и витрина: hero, карусель, уведомления, «Обо мне», вопросы и доступ к сайту</td>
  </tr>
</table>

## Функционал

<table>
  <tr>
    <td width="33%"><strong>Витрина</strong><br>Каталог с фильтрами и сортировкой, карточки с вариантами, каталог дизайнеров, расчёт корзины, страницы «Обо мне» и «Вопросы», редактируемый контент, опциональный пароль сайта.</td>
    <td width="33%"><strong>Админ-панель</strong><br>Таблица/сетка товаров, ручные товары, синхронизация источников, дедупликация, дизайнеры и бренды, таксономия и структура витрины, цены, вес, платежи, контент и безопасность.</td>
    <td width="33%"><strong>Платформа</strong><br>FastAPI API, модель каталога на PostgreSQL, Redis для кэша и лимитов, парсер с адаптерами источников, поток событий, фоновый воркер курсов, медиа-пайплайн.</td>
  </tr>
  <tr>
    <td width="33%"><strong>Синхронизация и импорт</strong><br>Реестр источников, плановый и ручной запуск, probe-задачи, статус по источникам, понятные ошибки, идемпотентное применение событий и отмена.</td>
    <td width="33%"><strong>Управление каталогом</strong><br>Видимость и наличие как отдельные оси, ручные цены и скидки, текстовые/HTML-описания, стеки изображений, очередь назначения фильтров и кастомные каталоги.</td>
    <td width="33%"><strong>Мерчандайзинг</strong><br>Маппинг и объединение дизайнеров, бейджи просмотра брендов/дизайнеров, категории витрины, карусель, уведомления, фото «Обо мне», вопросы и настройки доступа.</td>
  </tr>
  <tr>
    <td width="33%"><strong>Дедупликация</strong><br>Оценка кандидатов по дизайнеру, названию, цене, handle и SKU; решения merge/reject, история и отмена; объединённые товары сохраняют происхождение из источников.</td>
    <td width="33%"><strong>Ценообразование</strong><br>Настраиваемая рублёвая формула с обновлением курса Bybit, тарифами поставщиков, порогом/пошлиной/обработкой таможни, комиссией платежки, налогом, наценкой, надбавкой и округлением.</td>
    <td width="33%"><strong>Рантайм</strong><br>Docker Compose dev/prod, health-check, лимиты памяти и изоляция сервисов.</td>
  </tr>
</table>

## Архитектура

```mermaid
flowchart LR
  U1["Браузер витрины"] --> S["frontend-site :80"]
  U2["Браузер админки"] --> A["frontend-admin :80"]
  S -->|"/api/v1"| B["backend :8000"]
  A -->|"/api/v1"| B
  B --> DB[("PostgreSQL")]
  B --> R[("Redis")]
  B -->|"internal REST"| P["service :8000"]
  P -->|"HTTP / браузер"| SRC["Внешние магазины"]
  W["backend-worker"] --> DB
  W -->|"курсы"| BYBIT["Bybit P2P"]
```

| Слой | Стек |
|------|------|
| Витрина и админка | React 18, TypeScript, Vite, nginx |
| Backend API | FastAPI, Pydantic, SQLAlchemy, Alembic |
| Парсер | FastAPI, Python, Node.js, Chromium, Xvfb |
| Данные и кэш | PostgreSQL 15, Redis 7 |
| Рантайм | Docker Compose, reverse proxy, TLS |
| Платежи | Платёжные ссылки Antilopay и проверка callback |

Подробности — в [ARCHITECTURE.md](./ARCHITECTURE.md).

## Модули

Реализация разделена на три приватных репозитория. В публичном root-репозитории остаются compose-топология и документация.

<table>
  <tr>
    <td width="33%"><strong>backend</strong> <sub>Private</sub><br>FastAPI-приложение, модели и репозитории SQLAlchemy, миграции Alembic, auth/RBAC, каталог, дедупликация, цены, правила веса, контент сайта, платежи, медиа и оркестрация синхронизации.</td>
    <td width="33%"><strong>frontend</strong> <sub>Private</sub><br>Один workspace React + TypeScript + Vite с двумя точками входа: витрина `site` и панель управления `admin`, общий UI/API-код и конфиги nginx.</td>
    <td width="33%"><strong>service</strong> <sub>Private</sub><br>Рантайм парсера с адаптерами и стратегиями источников, browser runner, обогащение веса/описаний, sync/probe-задачи и поток событий.</td>
  </tr>
</table>

Публичный root содержит:

```text
docker-compose.yml        production-safe база
docker-compose.dev.yml    локальные порты, Adminer и dev-монтирования
docker-compose.prod.yml   guard обязательных секретов для ручного прода
docs/                     архитектура, модель данных, API, деплой
docs/assets/              баннер README и скриншоты продакшена
LICENSE                   проприетарная лицензия
```

## Живой продукт

Продукт работает на [antonshell.com](https://antonshell.com). Загляните в каталог, посмотрите подборки и оформите заказ, если захочется.

См. [DEPLOYMENT.md](./DEPLOYMENT.md) — локальный запуск и заметки по окружению.

## Контекст

Это коммерческий проект, выполненный на заказ для бренда **Anton Shell**. Продукт, исходный код и бренд-материалы принадлежат заказчику. Авторство разработчика и право демонстрировать работу в портфолио сохраняются.

Разработчик — [KroJIak](https://github.com/KroJIak)
