#!/bin/bash

apt update -y

# Install Java
apt install -y openjdk-17-jdk

# Install Docker
apt install -y docker.io
systemctl enable docker
systemctl start docker
usermod -aG docker vagrant

# Install Git
apt install -y git

# Install Jenkins
curl -fsSL https://pkg.jenkins.io/debian-stable/jenkins.io-2023.key | tee \
  /usr/share/keyrings/jenkins-keyring.asc > /dev/null

echo deb [signed-by=/usr/share/keyrings/jenkins-keyring.asc] \
  https://pkg.jenkins.io/debian-stable binary/ | tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

apt update -y
apt install -y jenkins
systemctl enable jenkins
systemctl start jenkins
