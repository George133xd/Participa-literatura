FROM php:8.3-apache
RUN apt-get update && apt-get install -y libpq-dev && docker-php-ext-install pdo_pgsql pdo_mysql && rm -rf /var/lib/apt/lists/*
COPY index.php conexion.php guardar.php docente.php estilos.css retos.js script.js /var/www/html/
EXPOSE 80
