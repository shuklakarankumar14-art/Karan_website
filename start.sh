#!/bin/sh
# Railway ka $PORT Apache ko dena + /data folders auto-fix (har start par)
P="${PORT:-80}"
sed -i "s/Listen 80/Listen ${P}/" /etc/apache2/ports.conf
sed -i "s/<VirtualHost \*:80>/<VirtualHost *:${P}>/" /etc/apache2/sites-available/000-default.conf
echo "ServerName localhost" > /etc/apache2/conf-enabled/servername.conf
mkdir -p /data/uploads
rm -rf /var/www/html/uploads
ln -s /data/uploads /var/www/html/uploads
chown -R www-data:www-data /data /var/www/html 2>/dev/null
echo "[Boot] FileShare Pro + KeyGate starting on port ${P}"
exec apache2-foreground
