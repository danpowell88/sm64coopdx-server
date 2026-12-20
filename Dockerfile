# sm64coopdx headless dedicated server. The image contains only the sm64coopdx release (no ROM);
# you supply your own Super Mario 64 (US) ROM as /data/baserom.us.z64.
FROM debian:trixie-slim
LABEL org.opencontainers.image.title="sm64coopdx headless server" \
      org.opencontainers.image.source="https://github.com/danpowell88/sm64coopdx-server"
ARG SM64_VERSION=v1.5.1
ARG SM64_SHA256=4229f82fc4395e78faf192c910ffcfcc1d70f59a558cadf0f63ae548901fa5f5
RUN apt-get update && \
    apt-get install -y --no-install-recommends ca-certificates curl unzip libsdl2-2.0-0 libgl1 libcurl4t64 && \
    curl -fsSL -o /tmp/s.zip "https://github.com/coop-deluxe/sm64coopdx/releases/download/${SM64_VERSION}/sm64coopdx_Linux.zip" && \
    echo "${SM64_SHA256}  /tmp/s.zip" | sha256sum -c - && \
    mkdir -p /opt/sm64 && unzip -q /tmp/s.zip -d /tmp/s && \
    d=$(dirname "$(find /tmp/s -name sm64coopdx -type f | head -1)") && cp -a "$d"/. /opt/sm64/ && \
    rm -f /opt/sm64/mods/cheats.lua && chmod -R a+rX /opt/sm64 && chmod 755 /opt/sm64/sm64coopdx && \
    rm -rf /tmp/s /tmp/s.zip && apt-get purge -y unzip && apt-get autoremove -y && rm -rf /var/lib/apt/lists/*
COPY mods/ /opt/extra-mods/
COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod 755 /opt/entrypoint.sh
ENV PORT=7777 \
    PLAYERS=16 \
    MODS="" \
    HOST_NAME="PyroLAN" \
    CONFIG="" \
    EXTRA_ARGS="" \
    HOME=/data/home \
    LD_LIBRARY_PATH=/opt/sm64
VOLUME ["/data"]
WORKDIR /opt/sm64
EXPOSE 7777/udp
ENTRYPOINT ["/opt/entrypoint.sh"]
