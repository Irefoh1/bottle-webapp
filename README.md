# Simple Web App — EC2 Deployment

A simple Flask web application deployed on an AWS EC2 instance.
This project demonstrates a basic cloud deployment workflow.

## Tech Stack

- Python 3
- Flask
- Gunicorn (production server)
- AWS EC2 (Ubuntu)

## Architecture

````
User → Internet → EC2 Security Group (Port 5000) → Gunicorn → Flask App
````

## Prerequisites

- An AWS account
- A key pair (.pem file) for SSH access
- Git installed locally

## Deployment Steps

### 1. Launch an EC2 Instance

- Go to **EC2 → Launch Instance**
- **AMI:** Ubuntu Server 24.04 LTS
- **Instance type:** t2.micro (free tier eligible)
- **Key pair:** Select or create one
- **Security Group:** Allow the following inbound rules:
  - SSH (port 22) — your IP only
  - Custom TCP (port 5000) — 0.0.0.0/0

- Launch the instance

### 2. SSH into the Instance

```bash
chmod 400 your-key.pem
ssh -i your-key.pem ubuntu@<your-ec2-public-ip>
```

### 3. Deploy the Application

```bash
# Download and run the deploy script
git clone https://github.com/YOUR_USERNAME/simple-web-app.git
cd simple-web-app
chmod +x deploy.sh
./deploy.sh
```

### 4. Access the Application

Open your browser and go to:

````
http://<your-ec2-public-ip>:5000
````

## Useful Commands

```bash
# Check app status
sudo systemctl status webapp

# View logs
sudo journalctl -u webapp -f

# Restart the app
sudo systemctl restart webapp

# Stop the app
sudo systemctl stop webapp
```

## Health Check

```bash
curl http://localhost:5000/health
```

Returns: `{"status": "healthy"}`

## Project Structure

````
simple-web-app/
├── app.py              # Main application
├── requirements.txt    # Python dependencies
├── deploy.sh           # Deployment script
├── templates/          # HTML templates
│   ├── base.html
│   ├── index.html
│   └── about.html
├── static/
│   └── style.css       # Stylesheet
├── .gitignore
└── README.md
````

## Cleanup

To avoid charges, terminate the EC2 instance when done:

**EC2 Console → Select instance → Instance State → Terminate**

## Author

Your Name
````

---

## Step 4 — Push to GitHub

Run these commands on your local machine:

```bash
# Create the project folder and add all files above
mkdir simple-web-app
cd simple-web-app

# Initialize git
git init
git add .
git commit -m "Initial commit - simple flask web app"

# Create a repo on GitHub called simple-web-app, then:
git remote add origin https://github.com/YOUR_USERNAME/simple-web-app.git
git branch -M main
git push -u origin main
```

---

## Step 5 — Deploy on EC2

```bash
# SSH into your instance
ssh -i your-key.pem ubuntu@<your-ec2-public-ip>

# Clone and deploy
git clone https://github.com/YOUR_USERNAME/simple-web-app.git
cd simple-web-app
chmod +x deploy.sh
./deploy.sh
```

Once it finishes, visit `http://<your-ec2-public-ip>:5000` in your browser and you should see your web app running.

---

## What the Deploy Script Does Behind the Scenes

Understanding each step matters more than just running the script. It updates the OS packages to patch any security vulnerabilities. It installs Python, pip, and venv because the base Ubuntu AMI may not have them. It clones your code from GitHub so the EC2 instance has your application. It creates a virtual environment to isolate your app's dependencies from the system Python. It installs Flask and Gunicorn from your requirements file. Finally, it creates a **systemd service** so that your app starts automatically if the instance reboots, and restarts itself if it crashes. Gunicorn is used instead of Flask's built-in server because Flask's server is meant for development only — Gunicorn handles multiple requests concurrently and is production-ready.

---
