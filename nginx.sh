#!/bin/bash
# Update all packages
yum update -y

# Install nginx (Amazon Linux 2023)
yum install -y nginx

# Enable nginx to start on boot
systemctl enable nginx

# Start nginx service
systemctl start nginx

# Create a simple index page
echo "<h1>Welcome to Nginx on Amazon Linux - AMRO</h1>" > /usr/share/nginx/html/index.html

# Restart nginx
systemctl restart nginx