# Dockerfile for CS 1.6 HLDS (Linux x86_64 with 32-bit libs)
FROM debian:stable-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV HLDS_DIR=/hlds
ENV STEAMCMDDIR=/steamcmd
ENV PORT=27015
ENV MAXPLAYERS=16
ENV MAP=de_dust2
ENV RCON_PASSWORD=changeme
ENV HOSTNAME="CS 1.6 Docker Server"

# required packages and 32-bit libs
RUN dpkg --add-architecture i386 \
 && apt-get update \
 && apt-get install -y --no-install-recommends \
    ca-certificates wget xz-utils lib32gcc-s1 lib32stdc++6 libcurl4-gnutls-dev libstdc++6 screen \
 && mkdir -p ${STEAMCMDDIR} ${HLDS_DIR} \
 && wget -qO- https://steamcdn-a.akamaihd.net/client/installer/steamcmd_linux.tar.gz | tar -xvz -C ${STEAMCMDDIR} \
 && rm -rf /var/lib/apt/lists/*

# copy entrypoint and default server.cfg template
COPY entrypoint.sh /entrypoint.sh
COPY server.cfg.template /server.cfg.template
RUN chmod +x /entrypoint.sh

WORKDIR ${HLDS_DIR}

# expose ports
# UDP port for game, TCP/UDP for Steam queries (common practice)
EXPOSE 27015/udp
EXPOSE 27015/tcp

# steamcmd install HLDS (on container start to ensure latest)
VOLUME ["/hlds"] 

ENTRYPOINT ["/entrypoint.sh"]