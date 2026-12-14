#!/bin/sh
cat > /tmp/config.json <<EOF
{"log":{"loglevel":"warning"},"inbounds":[{"port":${PORT:-8080},"listen":"0.0.0.0","protocol":"vless","settings":{"clients":[{"id":"${UUID}"}],"decryption":"none"},"streamSettings":{"network":"ws","wsSettings":{"path":"${WS_PATH:-/}"}}}],"outbounds":[{"protocol":"freedom"}]}
EOF
exec xray run -config /tmp/config.json
