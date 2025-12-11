#!/bin/bash

# Attendi che MariaDB sia pronto (un sleep semplice è spesso sufficiente in inception)
sleep 10

# Spostati nella directory di lavoro
cd /var/www/html

# Se wp-config.php non esiste, installiamo WP
if [ ! -f wp-config.php ]; then
    echo "Installazione WordPress in corso..."

    # Scarica i file core di WP
    wp core download --allow-root

    # Crea il file di configurazione
    wp config create \
        --dbname=$DB_NAME \
        --dbuser=$DB_USER \
        --dbpass=$DB_PASSWORD \
        --dbhost=$DB_HOST \
        --allow-root

    # Installa WP e crea l'admin
    wp core install \
        --url=$DOMAIN_NAME \
        --title="Inception" \
        --admin_user=$ADMIN_USER \
        --admin_password=$ADMIN_PASSWORD \
        --admin_email=$ADMIN_EMAIL \
        --allow-root

    # Crea l'utente semplice (non admin)
    wp user create \
        $USER1_NAME \
        $USER1_EMAIL \
        --user_pass=$USER1_PASS \
        --role=author \
        --allow-root
    
    echo "WordPress installato."
fi

# Assicura i permessi corretti
chown -R www-data:www-data /var/www/html

# Avvia PHP-FPM in foreground (Sostituisce il processo shell corrente)
# Nota: su Debian Bullseye la versione php è 7.4
exec /usr/sbin/php-fpm7.4 -F