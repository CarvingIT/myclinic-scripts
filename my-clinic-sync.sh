#!/usr/bin/bash

# clear old json files
cd /var/www/html/my-clinic
rm storage/app/private/backup/backup-*
# export new data
/usr/bin/php artisan MC:ExportData

scp storage/app/private/backup/backup-* myclinic@164.92.207.17:myclinic-sync-data/.
