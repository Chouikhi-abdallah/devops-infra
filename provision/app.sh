#!/bin/bash

apt update -y

# Install Docker
apt install -y docker.io docker-compose
systemctl enable docker
systemctl start docker
usermod -aG docker vagrant

# Install Git
apt install -y git
