FROM gotenberg/gotenberg:9-libreoffice

USER root

RUN apt-get update && apt-get install -y --no-install-recommends \
    fonts-crosextra-carlito \
    fonts-crosextra-caladea \
    fonts-liberation \
    fonts-liberation2 \
    fonts-dejavu \
    fonts-dejavu-extra \
    fonts-noto-core \
    fonts-noto-color-emoji \
    fonts-symbola \
    fonts-font-awesome \
    fonts-freefont-ttf \
    fontconfig \
    && fc-cache -fv \
    && rm -rf /var/lib/apt/lists/*

USER gotenberg
