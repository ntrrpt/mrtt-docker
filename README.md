## via docker compose:
46000
```yaml
services:
  mrtt:
    container_name: mrtt
    image: mrtt:custom
    build:
      context: https://github.com/ntrrpt/mrtt-docker.git
    ports:
      # - "46000:46000/tcp"
      - "46000:46000/udp"
    cap_drop:
      - ALL
    cap_add:
      - NET_ADMIN
      - NET_RAW
    ulimits:
      nproc: 65535
      nofile:
        soft: 65535
        hard: 65535
    devices:
      - /dev/net/tun:/dev/net/tun
    volumes:
      - /home/user/.mrtt:/etc/mrtt
    restart: unless-stopped
    stop_grace_period: 5s
    command:
      -password hunter2 -dns 8.8.8.8,1.1.1.1 -listen 0.0.0.0:46000
```