#!/bin/bash
# ssh -i ~/.ssh/first-vm_key.pem azureuser@20.86.146.39
# Update and Install git, then clone the repo
sudo apt update -y
sudo apt install git -y
sudo mkdir repo && cd repo
sudo chmod -R 777 .
git clone https://github.com/KristianMeier/cvr-dockerized.git .

# Install Docker
sudo apt install apt-transport-https ca-certificates curl software-properties-common -y
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository "deb [arch=amd64] https://download.docker.com/linux/ubuntu $(lsb_release -cs) stable"
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo apt update -y
sudo apt install docker-ce -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker azureuser

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
sudo ln -s /usr/local/bin/docker-compose /usr/bin/docker-compose

sudo ENV=prod LAMBDA_ENDPOINT=https://1emnh0zee1.execute-api.eu-north-1.amazonaws.com/test/ CLOUDFRONT_ENDPOINT=https://dkxdco2sxpp8z.cloudfront.net/ docker-compose up
