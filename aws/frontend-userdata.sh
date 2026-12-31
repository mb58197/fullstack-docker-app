#!/bin/bash
apt-get update -y
apt-get install -y nodejs npm git
git clone https://github.com /opt/fullstack-docker-app
cd /opt/fullstack-docker-app/frontend
npm install
export BACKEND_URL="http://<BACKEND-PRIVATE-IP>:5000"
nohup node server.js > /var/log/express-frontend.log 2>&1 &
