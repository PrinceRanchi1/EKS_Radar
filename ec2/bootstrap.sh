
#!/bin/bash
set -Eeuo pipefail

exec > >(tee -a /var/log/eks-radar-bootstrap.log) 2>&1

echo "Starting EKS Radar admin server setup"

apt-get update -y
apt-get install -y \
  git curl wget unzip jq \
  ca-certificates gnupg lsb-release \
  build-essential

# Install Node.js 22 and npm
curl -fsSL https://deb.nodesource.com/setup_22.x | bash -
apt-get install -y nodejs

# Install Docker
install -m 0755 -d /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
  -o /etc/apt/keyrings/docker.asc

chmod a+r /etc/apt/keyrings/docker.asc

echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" \
  > /etc/apt/sources.list.d/docker.list

apt-get update -y

apt-get install -y \
  docker-ce docker-ce-cli containerd.io \
  docker-buildx-plugin docker-compose-plugin

systemctl enable docker
systemctl start docker

usermod -aG docker ubuntu

# Install AWS CLI v2
ARCH=$(uname -m)

if [ "$ARCH" = "x86_64" ]; then
  AWS_ARCH="x86_64"
elif [ "$ARCH" = "aarch64" ]; then
  AWS_ARCH="aarch64"
else
  echo "Unsupported architecture: $ARCH"
  exit 1
fi

curl "https://awscli.amazonaws.com/awscli-exe-linux-${AWS_ARCH}.zip" \
  -o /tmp/awscliv2.zip

unzip -q /tmp/awscliv2.zip -d /tmp
/tmp/aws/install

# Install Terraform
wget -O- https://apt.releases.hashicorp.com/gpg |
  gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg

echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(. /etc/os-release && echo "$VERSION_CODENAME") main" \
  > /etc/apt/sources.list.d/hashicorp.list

apt-get update -y
apt-get install -y terraform

# Install kubectl
KUBECTL_VERSION=$(curl -fsSL https://dl.k8s.io/release/stable.txt)

curl -fsSLo /usr/local/bin/kubectl \
  "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"

chmod +x /usr/local/bin/kubectl

# Install Helm
curl -fsSL https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# Clone EKS Radar repository
PROJECT_DIR="/opt/EKS_Radar"
REPO_URL="https://github.com/PrinceRanchi1/EKS_Radar.git"

if [ ! -d "$PROJECT_DIR/.git" ]; then
  git clone "$REPO_URL" "$PROJECT_DIR"
else
  echo "Repository already exists"
fi

chown -R ubuntu:ubuntu "$PROJECT_DIR"

echo "EKS Radar admin server setup completed"

echo "Installed versions:"
git --version
node --version
npm --version
docker --version
aws --version
terraform version
kubectl version --client
helm version

echo "Project location: $PROJECT_DIR"
