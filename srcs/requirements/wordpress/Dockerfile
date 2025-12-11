FROM debian:bullseye

# Installa PHP e le estensioni necessarie + wget/curl per wp-cli e mariadb-client per debug
RUN apt-get update && apt-get install -y \
    php7.4 \
    php7.4-fpm \
    php7.4-mysql \
    mariadb-client \
    wget \
    curl \
    && rm -rf /var/lib/apt/lists/*

# Configurazione PHP-FPM
# Copia il file di configurazione personalizzato
COPY conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf

# Installa WP-CLI
RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar \
    && chmod +x wp-cli.phar \
    && mv wp-cli.phar /usr/local/bin/wp

# Crea la directory necessaria per il socket di PHP (anche se usiamo TCP, PHP-FPM la richiede per avviarsi)
RUN mkdir -p /run/php

# Copia lo script di setup
COPY tools/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh

# Imposta la directory di lavoro
WORKDIR /var/www/html

EXPOSE 9000

ENTRYPOINT ["/usr/local/bin/setup.sh"]