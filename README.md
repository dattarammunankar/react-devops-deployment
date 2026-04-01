# React eCommerce Web-App CI/CD Deployment

This project demonstrates a full-scale DevOps lifecycle, transitioning a React-based eCommerce application from source code to a monitored, production-ready environment on AWS.

## 🚀 Project Overview
The goal of this project was to automate the build, test, and deployment process using a Jenkins CI/CD pipeline, Docker containerization, and AWS infrastructure, ensuring high availability and continuous monitoring.

## 🛠 Tech Stack
* **Cloud:** AWS (EC2 t2.medium)
* **CI/CD:** Jenkins
* **Containerization:** Docker & Docker Compose
* **Version Control:** Git & GitHub
* **Registry:** Docker Hub (Public & Private Repos)
* **Monitoring:** Uptime Kuma (Open-source)
* **Environment:** Ubuntu 24.04 LTS

## 📋 Technical Requirements Fulfilled

### 1. Dockerization
- Created a multi-stage `Dockerfile` to optimize the React build.
- Implemented `docker-compose.yml` for simplified container orchestration and port mapping (80:80).

### 2. Bash Scripting
Two automated scripts were developed to handle the pipeline logic:
- `build.sh`: Automates the Docker image creation and tagging process.
- `deploy.sh`: Handles environment cleanup (port clearing) and container deployment.

### 3. CI/CD Pipeline (Jenkins)
- Configured a Jenkins Pipeline script (Jenkinsfile) to pull code from the `dev` branch.
- Automated Docker login and image push to **Docker Hub**.
- Implemented logic to push to `dev-repo` (Public) and `prod-repo` (Private) based on branch merges.

### 4. AWS Infrastructure & Security
- Launched and configured an EC2 instance.
- **Security Groups (SG):**
    - Port 80: Open to `0.0.0.0/0` for public web access.
    - Port 22 (SSH): Restricted to **My IP** for secure server management.

### 5. Monitoring
- Deployed **Uptime Kuma** as a standalone container.
- Configured real-time health checks for the web application with automated status alerts.

## 📸 Proof of Completion
*Screenshots for the following are available in the `/screenshots` folder:*
1. Jenkins Pipeline Stage View (Successful Build #11).
2. AWS EC2 Console & Security Group Configurations.
3. Docker Hub Repositories (Public/Private status).
4. Live Application Landing Page.
5. Uptime Kuma Monitoring Dashboard (100% Uptime).

## 🔗 Links
- **Deployed Site:** [http://44.243.26.177](http://44.243.26.177)
- **Monitoring Dashboard:** [http://44.243.26.177:3001](http://44.243.26.177:3001)

---
**Developed by:** Dattaram Munankar
