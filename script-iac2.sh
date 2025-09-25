#!/bin/bash

echo "Atualizando e aplicando atualizações..."

apt-get update && apt-get upgrade -y

echo "Instalando o apache2 e unzip..."

apt-get install apache2 -y
apt-get install unzip -y

echo "Fazendo download dos arquivos necessarios no /tmp..."

echo "Mudando de diretório"
cd /tmp

echo "Baixando arquivos"
wget https://github.com/denilsonbonatti/linux-site-dio/archive/refs/heads/main.zip

echo "Descompactando"
unzip main.zip

echo "Entrando na pasta dos arquivos"
cd linux-site-dio-main

echo "Copiando os arquivos para a pasta do apache"
cp -R * /var/www/html/


