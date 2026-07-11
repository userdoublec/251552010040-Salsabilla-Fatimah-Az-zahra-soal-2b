#!/bin/sh

# Baca secrets dari /run/secrets/
USERNAME=$(cat /run/secrets/username)
PASSWORD=$(cat /run/secrets/password)

# Generate auth-config.js
cat > /usr/share/nginx/html/auth-config.js << EOL
const AUTH_USER = "$USERNAME";
const AUTH_PASS = "$PASSWORD";
EOL

# Jalankan Nginx
exec nginx -g 'daemon off;'
