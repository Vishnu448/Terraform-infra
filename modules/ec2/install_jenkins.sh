#!/bin/bash
set -euxo pipefail

echo "🚀 Starting Jenkins + Docker + AWS CLI setup on Ubuntu 24.04 ..."

# ==========================================================
# Update & upgrade system
# ==========================================================
sudo apt-get update -y
sudo apt-get upgrade -y
sudo apt-get install -y curl wget gnupg2 ca-certificates lsb-release unzip fontconfig openjdk-17-jre

# ==========================================================
# Install Jenkins (latest LTS — verified for Ubuntu 24.04)
# ==========================================================
echo "📦 Installing Jenkins..."

# Remove any existing Jenkins repo (cleanup)
sudo rm -f /etc/apt/sources.list.d/jenkins.list || true
sudo rm -f /usr/share/keyrings/jenkins-keyring.gpg || true

# Add Jenkins GPG key (2023+ secure keyring format)
sudo mkdir -p /usr/share/keyrings
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key \
  | sudo gpg --dearmor -o /usr/share/keyrings/jenkins-keyring.gpg

# Add Jenkins repository
echo "deb [signed-by=/usr/share/keyrings/jenkins-keyring.gpg] \
https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null

# Update and install Jenkins
sudo apt-get update -y
sudo apt-get install -y jenkins

# Enable and start Jenkins
sudo systemctl daemon-reload
sudo systemctl enable jenkins
sudo systemctl start jenkins

# Wait for Jenkins service to be active
echo "⏳ Waiting for Jenkins service to start..."
sleep 10
sudo systemctl status jenkins --no-pager || true

# ==========================================================
# Install Docker (with Compose plugin)
# ==========================================================
echo "🐳 Installing Docker..."

sudo apt-get remove -y docker docker-engine docker.io containerd runc || true
sudo apt-get install -y ca-certificates curl gnupg

sudo install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable" \
  | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-compose-plugin

# Add Jenkins user to Docker group (so Jenkins can run docker)
sudo usermod -aG docker jenkins
sudo systemctl enable docker
sudo systemctl start docker

# ==========================================================
# Install AWS CLI v2
# ==========================================================
echo "☁️ Installing AWS CLI v2..."
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install
rm -rf aws awscliv2.zip

# ==========================================================
# Verify installations
# ==========================================================
echo "🔍 Verifying installations..."
docker --version || echo "Docker not found!"
aws --version || echo "AWS CLI not found!"
java -version || echo "Java not found!"
sudo systemctl status jenkins --no-pager || true

# ==========================================================
# Output Jenkins initial admin password
# ==========================================================
echo "✅ Jenkins + Docker + AWS CLI installed successfully!"
echo "--------------------------------------------------------"
echo "Jenkins initial admin password:"
sudo cat /var/lib/jenkins/secrets/initialAdminPassword || echo "Password not yet generated"
echo "--------------------------------------------------------"
echo "Access Jenkins via: http://<your-public-ip>:8080"
