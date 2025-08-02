# 🚀 Развертывание CRM API на Render

## 📋 Шаги для развертывания

### 1. **Создание репозитория на GitHub**
1. Создайте новый репозиторий на GitHub: `crm-api-server`
2. Скопируйте все файлы из этой папки в репозиторий
3. Отправьте код в GitHub

### 2. **Развертывание на Render**
1. Перейдите на [render.com](https://render.com)
2. Нажмите "New +" → "Web Service"
3. Подключите репозиторий `crm-api-server`
4. Настройте параметры:

**Основные настройки:**
- **Name**: `crm-api-server`
- **Environment**: `Node`
- **Build Command**: `npm install`
- **Start Command**: `npm start`
- **Health Check Path**: `/api/health`

**Environment Variables:**
- `NODE_ENV`: `production`
- `PORT`: `10000` (автоматически настраивается Render)

### 3. **Создание сервиса**
1. Нажмите "Create Web Service"
2. Render автоматически развернет CRM API
3. Дождитесь завершения развертывания

## 🧪 Тестирование

### Проверка развертывания
```bash
# Проверка health
curl https://crm-api-server.onrender.com/api/health

# Создание пользователя
curl -X POST -H "Authorization: Bearer crm_539493_2024_auth_token_secure_key" \
  -H "Content-Type: application/json" \
  -d '{"name":"Тест","email":"test@example.com","type":"student","phone":"+7(999)123-45-67","joinDate":"2025-08-01"}' \
  https://crm-api-server.onrender.com/api/users

# Получение пользователей
curl -H "Authorization: Bearer crm_539493_2024_auth_token_secure_key" \
  https://crm-api-server.onrender.com/api/users
```

## 📊 Результат

После успешного развертывания:
- ✅ **CRM API доступен**: `https://crm-api-server.onrender.com/api`
- ✅ **Health Check работает**: `https://crm-api-server.onrender.com/api/health`
- ✅ **Все endpoints функционируют**
- ✅ **Аутентификация работает**

## 🔧 Обновление основного приложения

После развертывания CRM API обновите `render.yaml` в основном приложении:

```yaml
- key: CRM_API_URL
  value: https://crm-api-server.onrender.com/api
```

## 🎉 Готово!

CRM API готов к использованию! Теперь регистрация будет работать с любых устройств. 