FROM debian:12

ENV DEBIAN_FRONTEND=noninteractive

# Installa Nginx, OpenSSL e altri strumenti utili
RUN apt update -y && \
    apt install -y nginx openssl vim ca-certificates && \
    rm -rf /var/lib/apt/lists/*

# Prepara la directory root del volume (/var/www/html) e assegna i permessi www-data.
RUN mkdir -p /var/www/html && \
    chown -R www-data:www-data /var/www/html

# Copia il file di configurazione di Nginx personalizzato 
COPY ./conf/default.conf /etc/nginx/conf.d/

# Comando per avviare Nginx in foreground, mantenendo il container attivo
CMD ["nginx", "-g", "daemon off;"]