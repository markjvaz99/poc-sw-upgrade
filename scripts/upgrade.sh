#!/bin/bash

CONTAINER="poc-tomcat"

echo "Stopping container..."
docker stop $CONTAINER

echo "Backing up old WAR..."
docker cp $CONTAINER:/usr/local/tomcat/webapps/app.war ./app_backup.war 2>/dev/null

echo "Rebuilding container with new WAR..."
docker compose down
docker compose build
docker compose up -d

echo "Applying merged config..."
docker cp output/merged.yaml $CONTAINER:/config/config.yaml

echo "Upgrade complete"
