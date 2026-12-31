#!/bin/bash
apt-get update -y
apt-get install -y python3-pip python3-venv git
git clone https://github.com /opt/fullstack-docker-app
cd /opt/fullstack-docker-app/backend
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
export MONGO_URI="mongodb+srv://<username>:<password>@<cluster-url>/?retryWrites=true&w=majority"
nohup python app.py > /var/log/flask-backend.log 2>&1 &
