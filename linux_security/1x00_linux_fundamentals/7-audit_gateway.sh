#!/bin/bash

AUDITOR="$1"
WRAPPER="/usr/local/bin/audit-read-secret"

cat << 'EOF' > "$WRAPPER"
#!/bin/bash
cat /var/www/html/secret_config.php
EOF

chown root:root "$WRAPPER"
chmod 755 "$WRAPPER"

echo "$AUDITOR ALL=(root) NOPASSWD: $WRAPPER" > /etc/sudoers.d/audit-gateway
chmod 440 /etc/sudoers.d/audit-gateway
visudo -cf /etc/sudoers.d/audit-gateway
