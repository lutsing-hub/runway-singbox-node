FROM ghcr.io/sagernet/sing-box:latest
ENV PORT=8080
EXPOSE 8080
USER 1000
ENTRYPOINT ["/bin/sh", "-c", "UUID=${VLESS_UUID:-$(cat /proc/sys/kernel/random/uuid)}; WS_PATH=${WS_PATH:-/ws-$(cat /proc/sys/kernel/random/uuid | cut -c1-8)}; echo VLESS_UUID=$UUID WS_PATH=$WS_PATH PORT=$PORT; printf '{\"log\":{\"level\":\"info\"},\"inbounds\":[{\"type\":\"vless\",\"tag\":\"vless-in\",\"listen\":\"::\",\"listen_port\":%s,\"users\":[{\"uuid\":\"%s\"}],\"transport\":{\"type\":\"ws\",\"path\":\"%s\"}}],\"outbounds\":[{\"type\":\"direct\",\"tag\":\"direct\"}]}' \"$PORT\" \"$UUID\" \"$WS_PATH\" > /tmp/config.json; exec sing-box run -c /tmp/config.json"]
