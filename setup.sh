
#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: sudo ./setup.sh N"
    exit 1
fi

N="$1"


getent group "sales$N" >/dev/null || groupadd "sales$N"
getent group "hr$N" >/dev/null || groupadd "hr$N"


id "ali$N" >/dev/null 2>&1 || useradd -m -g "sales$N" "ali$N"
id "sara$N" >/dev/null 2>&1 || useradd -m -g "sales$N" "sara$N"
id "omar$N" >/dev/null 2>&1 || useradd -m -g "hr$N" "omar$N"
id "zara$N" >/dev/null 2>&1 || useradd -m -g "hr$N" "zara$N"


mkdir -p "/srv/sales$N" "/srv/hr$N"
chown root:"sales$N" "/srv/sales$N"
chown root:"hr$N" "/srv/hr$N"
chmod 2770 "/srv/sales$N" "/srv/hr$N"


mkdir -p /srv/backups
chown root:root /srv/backups
chmod 700 /srv/backups

