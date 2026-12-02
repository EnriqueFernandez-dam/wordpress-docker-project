#!/bin/bash

echo "Actualizando sistema..."
apt-get update

echo "Instalando Docker..."
apt-get install -y docker.io docker-compose git

systemctl enable docker
systemctl start docker

echo "Clonando repositorio GitHub..."

cd /home/vagrant

if [ ! -d "wordpress-docker-project" ]; then
    git clone https://github.com/EnriqueFernandez-dam/wordpress-docker-project.git 
else
    cd wordpress-docker-project
    git pull
fi

cd /home/vagrant/wordpress-docker-project

echo "Comprobando .env con las contraseñas de la base de datos..."
if [ ! -f .env ]; then
    echo "Creando .env con contraseñas aleatorias"
    cat > .env << EOF_ENV
MARIADB_ROOT_PASSWORD=$(openssl rand -hex 16)
MARIADB_PASSWORD=$(openssl rand -hex 16)
EOF_ENV
fi

echo "Levantando Docker Compose..."
docker-compose down
docker-compose up -d