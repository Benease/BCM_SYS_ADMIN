FROM wordpress:6.5-php8.2-fpm
RUN apt-get update && apt-get install -y libfcgi-bin && rm -rf /var/lib/apt/lists/*