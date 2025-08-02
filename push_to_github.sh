#!/bin/bash

echo "🚀 Отправка CRM API Server на GitHub..."

# Проверяем, что мы в правильной директории
if [ ! -f "server.cjs" ]; then
    echo "❌ Ошибка: server.cjs не найден. Убедитесь, что вы в папке crm-api-server"
    exit 1
fi

# Проверяем git статус
echo "📋 Проверяем git статус..."
git status

echo ""
echo "📝 Инструкции для отправки на GitHub:"
echo ""
echo "1. Создайте репозиторий на GitHub:"
echo "   - Откройте https://github.com/new"
echo "   - Название: crm-api-server"
echo "   - Публичный репозиторий"
echo "   - НЕ добавляйте README, .gitignore, лицензию"
echo ""
echo "2. После создания репозитория выполните эти команды:"
echo ""
echo "   git remote add origin https://github.com/YOUR_USERNAME/crm-api-server.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "3. Замените YOUR_USERNAME на ваше имя пользователя GitHub"
echo ""
echo "✅ После этого код будет отправлен на GitHub!"
echo ""
echo "📚 Документация готова:"
echo "   - README.md - Краткая инструкция"
echo "   - FINAL_DEPLOYMENT_GUIDE.md - Подробная инструкция"
echo "   - QUICK_GITHUB_SETUP.md - Быстрая настройка GitHub"
echo ""
echo "🎯 Готово к развертыванию на Render!" 