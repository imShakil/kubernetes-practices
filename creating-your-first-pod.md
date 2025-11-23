# Creatubg Your First Pod

## Setup VM

```sh
# Install Docker
sudo curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh ./get-docker.sh
sudo rm get-docker.sh

# Start Docker Daemon
sudo systemctl enable --now docker

# Add user to docker
sudo usermod -aG docker ubuntu 2>/dev/null || true

# Relogin
sudo su - $USER

# Install Minikube
curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64

# Add alias
sudo vi ~/.bashrc

# add this line at the end
alias kubectl="minikube kubectl --"

# Reload .bashrc
source ~/.bashrc
```

## Start Using Minikube

```sh
minikube version
docker --version
kubectl version

minikube start
minikube dashboard

# custom parameter
minikube start --driver=docker
minikube dashboard --port 8081 &

# SSH Tunnel to Minikube Dashboard
ssh -L 8081:127.0.0.1:8081 ubuntu@<VM-public-ip>
```
