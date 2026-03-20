#!/bin/bash
echo "Este es un mensaje" >> ~/mensaje.txt

apt-get update -y
apt-get install apache2 -y
systemctl enable apache2
systemctl start apache2