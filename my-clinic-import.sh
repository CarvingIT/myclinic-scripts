#!/usr/bin/bash

cd /var/www/html/my-clinic
mkdir -p $HOME/myclinic-imported
for f in `ls $1/*.json`; do
    echo "Importing $f"
    php artisan MC:ImportData --file=$f
    mv $f $HOME/myclinic-imported/.
done;
