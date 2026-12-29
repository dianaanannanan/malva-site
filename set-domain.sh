#!/bin/sh
# Використання: sh set-domain.sh https://your-domain.com   (без / в кінці)
[ -z "$1" ] && echo "вкажіть домен" && exit 1
for f in index.html robots.txt sitemap.xml; do sed -i.bak "s#https://TODO-DOMAIN#$1#g" "$f" && rm -f "$f.bak"; done
echo "Готово: $1"
