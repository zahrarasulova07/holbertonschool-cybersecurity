#!/bin/bash

DIR="$1"
GROUP="$2"

mkdir -p "$DIR"
chown root:"$GROUP" "$DIR"
chmod 2750 "$DIR"

cat > /etc/logrotate.d/app <<EOF
$DIR/*.log {
    daily
    rotate 7
    missingok
    notifempty
    compress
    create 0640 root $GROUP
}
EOF

chmod 644 /etc/logrotate.d/app
