#!/bin/bash

echo "Creating volumes directories..."
mkdir -p ./volumes/db
mkdir -p ./volumes/mattermost/{config,data,logs,plugins,client/plugins}

echo "Setting correct permissions for Mattermost (User 2000)..."
sudo chown -R 2000:2000 ./volumes/mattermost

echo "Starting Mattermost and Database containers..."
# اگر از نسخه جدید داکر استفاده می‌کنید، به جای docker-compose از docker compose استفاده کنید
docker-compose up -d

echo "================================================="
echo "Deployment successful!"
echo "Please wait a minute for the database to initialize."
echo "Access your Mattermost via the IP/Domain and Port specified in .env"
echo "To view logs, run: docker-compose logs -f mattermost"
echo "================================================="
