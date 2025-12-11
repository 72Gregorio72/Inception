FROM debian:bullseye

# Installa MariaDB
RUN apt-get update && \
    apt-get install -y mariadb-server && \
    rm -rf /var/lib/apt/lists/*

# Crea le directory necessarie e imposta i permessi
RUN mkdir -p /var/run/mysqld \
    && chown -R mysql:mysql /var/run/mysqld \
    && chmod 777 /var/run/mysqld

# Copia la configurazione custom
COPY conf/50-server.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

# Copia lo script di avvio
COPY tools/setup.sh /usr/local/bin/setup.sh
RUN chmod +x /usr/local/bin/setup.sh

EXPOSE 3306

ENTRYPOINT ["/usr/local/bin/setup.sh"]