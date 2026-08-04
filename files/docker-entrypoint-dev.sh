#!/bin/sh

# Making sure php has write permission for volume folders
chown -R www-data:www-data /var/www/html

# Running passed entry point:
exec "$@"