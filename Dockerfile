FROM node:26-trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends \
    bash ca-certificates curl git python3 make g++ \
    ffmpeg imagemagick speedtest-cli \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -d /home/container -s /bin/bash container
ENV USER=container HOME=/home/container
WORKDIR /home/container
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
USER container
STOPSIGNAL SIGINT
CMD ["/bin/bash", "/entrypoint.sh"]
