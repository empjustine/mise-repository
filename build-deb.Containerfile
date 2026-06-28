FROM docker.io/library/debian:trixie-slim

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl dpkg-dev \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /root/debbuild
