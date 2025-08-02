# 🚀 CRM API Server

CRM API сервер для платформы репетиторства с поддержкой паролей и CORS.

## 📋 Быстрое развертывание

### 1. Создайте репозиторий на GitHub
- Откройте https://github.com/new
- Название: `crm-api-server`
- Публичный репозиторий
- НЕ добавляйте README, .gitignore, лицензию

### 2. Подключите локальный репозиторий
```bash
git remote add origin https://github.com/YOUR_USERNAME/crm-api-server.git
git branch -M main
git push -u origin main
```

### 3. Разверните на Render
- Откройте https://render.com/dashboard
- New + → Web Service
- Подключите репозиторий `crm-api-server`
- Настройте:
  - Name: `crm-api-server`
  - Environment: `Node`
  - Build Command: `npm install`
  - Start Command: `npm start`
  - Health Check Path: `/api/health`

### 4. Обновите основное приложение
В `render.yaml` основного проекта измените:
```yaml
- key: CRM_API_URL
  value: https://YOUR_RENDER_URL.onrender.com/api
```

## 🧪 Тестирование

```bash
# Проверка здоровья
curl https://YOUR_RENDER_URL.onrender.com/api/health

# Создание пользователя с паролем
curl -X POST https://YOUR_RENDER_URL.onrender.com/api/users \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer crm_539493_2024_auth_token_secure_key" \
  -d '{
    "name": "Тестовый Пользователь",
    "email": "test@example.com",
    "password": "test123",
    "type": "student",
    "phone": "+7(999)123-45-67",
    "subjects": ["Математика"]
  }'
```

## ✅ Готово!

После развертывания:
- CRM API доступен по адресу: `https://YOUR_RENDER_URL.onrender.com/api`
- Основное приложение отправляет данные в CRM
- Пользователи регистрируются с паролями
- Все данные отображаются в CRM системе

## 📚 Документация

- `FINAL_DEPLOYMENT_GUIDE.md` - Подробная инструкция
- `GITHUB_SETUP.md` - Настройка GitHub
- `deploy.sh` - Скрипт автоматического развертывания 