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
    && rm -rf /var/lib/apt/lists/*

# Force exact metric-compatible font matching for Microsoft Word fonts
RUN printf '<?xml version="1.0"?>\n\
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">\n\
<fontconfig>\n\
  <alias><family>Calibri</family><prefer><family>Carlito</family></prefer></alias>\n\
  <alias><family>Aptos</family><prefer><family>Carlito</family></prefer></alias>\n\
  <alias><family>Cambria</family><prefer><family>Caladea</family></prefer></alias>\n\
  <alias><family>Arial</family><prefer><family>Liberation Sans</family></prefer></alias>\n\
  <alias><family>Times New Roman</family><prefer><family>Liberation Serif</family></prefer></alias>\n\
  <alias><family>Courier New</family><prefer><family>Liberation Mono</family></prefer></alias>\n\
  <alias><family>Segoe UI</family><prefer><family>Carlito</family></prefer></alias>\n\
</fontconfig>\n' > /etc/fonts/local.conf \
    && fc-cache -fv

USER gotenberg

CMD ["gotenberg", "--api-timeout=180s"]
