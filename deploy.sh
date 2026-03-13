#!/bin/bash
set -e

echo "===== Updating system ====="
sudo apt-get update -y
sudo apt-get upgrade -y

echo "===== Installing Python and pip ====="
sudo apt-get install -y python3 python3-pip python3-venv git

echo "===== Cloning the repository ====="
cd /home/ubuntu
if [ -d "simple-web-app" ]; then
    cd simple-web-app
    git pull origin main
else
    git clone https://github.com/YOUR_USERNAME/simple-web-app.git
    cd simple-web-app
fi

echo "===== Setting up virtual environment ====="
python3 -m venv venv
source venv/bin/activate

echo "===== Installing dependencies ====="
pip install -r requirements.txt

echo "===== Stopping existing app (if running) ====="
sudo systemctl stop webapp 2>/dev/null || true

echo "===== Creating systemd service ====="
sudo tee /etc/systemd/system/webapp.service > /dev/null <<EOF
[Unit]
Description=Flask Web Application
After=network.target

[Service]
User=ubuntu
WorkingDirectory=/home/ubuntu/simple-web-app
ExecStart=/home/ubuntu/simple-web-app/venv/bin/gunicorn --bind 0.0.0.0:5000 --workers 3 app:app
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

echo "===== Starting the application ====="
sudo systemctl daemon-reload
sudo systemctl enable webapp
sudo systemctl start webapp

echo "===== Deployment complete ====="
echo "App is running on port 5000"