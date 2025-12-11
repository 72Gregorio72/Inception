#!/bin/bash

# Assicura che le directory abbiano i permessi corretti
mkdir -p /var/run/mysqld
chown -R mysql:mysql /var/run/mysqld
chown -R mysql:mysql /var/lib/mysql

# Inizializza il database solo se non esiste la cartella del DB specifico
if [ ! -d "/var/lib/mysql/$MYSQL_DATABASE" ]; then
    
    echo "Inizializzazione MariaDB..."
    
    # Inizializza la directory dei dati
    mysql_install_db --user=mysql --datadir=/var/lib/mysql

    # Avvia MariaDB in background per la configurazione
    mysqld_safe --datadir=/var/lib/mysql --skip-networking &
    pid=$!

    # Aspetta che il server sia pronto (ping loop)
    echo "Attesa avvio MariaDB temporaneo..."
    until mysqladmin ping >/dev/null 2>&1; do
        sleep 1
    done

    echo "Configurazione utenti e permessi..."
    
    # Configurazione SQL
    # 1. Crea DB
    # 2. Crea Utente
    # 3. Imposta password root e permessi localhost
    mysql -u root <<EOF
    CREATE DATABASE IF NOT EXISTS \`${MYSQL_DATABASE}\`;
    CREATE USER IF NOT EXISTS \`${MYSQL_USER}\`@'%' IDENTIFIED BY '${MYSQL_PASSWORD}';
    GRANT ALL PRIVILEGES ON \`${MYSQL_DATABASE}\`.* TO \`${MYSQL_USER}\`@'%';
    ALTER USER 'root'@'localhost' IDENTIFIED BY '${MYSQL_ROOT_PASSWORD}';
    FLUSH PRIVILEGES;
EOF

    echo "Configurazione completata. Arresto server temporaneo..."
    
    # Ferma il server temporaneo usando la password di root appena impostata
    mysqladmin -u root -p"$MYSQL_ROOT_PASSWORD" shutdown
    
    # Aspetta che il processo termini davvero
    wait "$pid"
    
    echo "MariaDB inizializzato correttamente."
else
    echo "Il database esiste già. Avvio normale."
fi

# Avvia MariaDB in foreground (PID 1)
exec mysqld_safe --datadir=/var/lib/mysql