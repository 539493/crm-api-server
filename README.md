# 🚀 CRM API Server

## Описание
CRM API сервер для платформы обучения. Обрабатывает пользователей, тикеты и статистику.

## Установка
```bash
npm install
```

## Запуск
```bash
npm start
```

## Endpoints

### Пользователи
- `POST /api/users` - создание пользователя
- `GET /api/users` - список пользователей
- `GET /api/users/stats` - статистика пользователей

### Тикеты
- `POST /api/tickets` - создание тикета
- `GET /api/tickets` - список тикетов
- `GET /api/tickets/stats` - статистика тикетов

### Система
- `GET /api/health` - проверка работоспособности

## Аутентификация
Все запросы требуют API ключ в заголовке:
```
Authorization: Bearer crm_539493_2024_auth_token_secure_key
```

## Развертывание на Render
1. Подключите репозиторий к Render
2. Настройте как Web Service
3. Build Command: `npm install`
4. Start Command: `npm start`
5. Health Check Path: `/api/health`

## Environment Variables
- `NODE_ENV`: `production`
- `PORT`: `10000` (автоматически настраивается Render) 