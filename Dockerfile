FROM gotenberg/gotenberg:9-libreoffice

USER root

# Install comprehensive fonts (Microsoft twins, icons, emojis, math, Devanagari/Hindi, CJK, Arabic)
# plus image/SVG/vector rendering libraries for sharp embedded graphics
RUN apt-get update && apt-get install -y --no-install-recommends \
    fontconfig \
    # Metric-compatible Microsoft Word fonts (Calibri, Cambria, Arial, Times New Roman, Courier)
    fonts-crosextra-carlito \
    fonts-crosextra-caladea \
    fonts-liberation \
    fonts-liberation2 \
    # Core & modern web/resume fonts (Roboto, Open Sans, Lato, Inter-like, DejaVu, FreeFont, Ubuntu)
    fonts-dejavu \
    fonts-dejavu-core \
    fonts-dejavu-extra \
    fonts-freefont-ttf \
    fonts-freefont-otf \
    fonts-ubuntu \
    fonts-roboto \
    fonts-open-sans \
    fonts-lato \
    fonts-inter \
    # Icons, Symbols, Checkmarks, Emojis & Math glyphs
    fonts-symbola \
    fonts-font-awesome \
    fonts-material-design-icons-iconfont \
    fonts-noto-color-emoji \
    fonts-stix \
    # Complete International & Indian language support (Hindi/Devanagari, Bengali, Tamil, Arabic, CJK)
    fonts-noto-core \
    fonts-noto-extra \
    fonts-lohit-deva \
    fonts-gargi \
    fonts-samyak-deva \
    fonts-noto-cjk \
    # Vector, SVG & image decoding libraries for crisp graphics inside DOCX/PPTX/HTML
    librsvg2-2 \
    librsvg2-common \
    libgdk-pixbuf-2.0-0 \
    libjpeg-turbo8 \
    libpng16-16 \
    libwebp7 \
    imagemagick \
    && rm -rf /var/lib/apt/lists/*

# Force exact font substitution aliases so LibreOffice matches Word line widths & prevents overflow
RUN printf '<?xml version="1.0"?>\n\
<!DOCTYPE fontconfig SYSTEM "fonts.dtd">\n\
<fontconfig>\n\
  <alias><family>Calibri</family><prefer><family>Carlito</family></prefer></alias>\n\
  <alias><family>Aptos</family><prefer><family>Carlito</family></prefer></alias>\n\
  <alias><family>Segoe UI</family><prefer><family>Carlito</family></prefer></alias>\n\
  <alias><family>Cambria</family><prefer><family>Caladea</family></prefer></alias>\n\
  <alias><family>Georgia</family><prefer><family>Caladea</family></prefer></alias>\n\
  <alias><family>Arial</family><prefer><family>Liberation Sans</family></prefer></alias>\n\
  <alias><family>Helvetica</family><prefer><family>Liberation Sans</family></prefer></alias>\n\
  <alias><family>Verdana</family><prefer><family>DejaVu Sans</family></prefer></alias>\n\
  <alias><family>Tahoma</family><prefer><family>DejaVu Sans</family></prefer></alias>\n\
  <alias><family>Times New Roman</family><prefer><family>Liberation Serif</family></prefer></alias>\n\
  <alias><family>Courier New</family><prefer><family>Liberation Mono</family></prefer></alias>\n\
  <alias><family>Consolas</family><prefer><family>DejaVu Sans Mono</family></prefer></alias>\n\
</fontconfig>\n' > /etc/fonts/local.conf \
    && fc-cache -fv

USER gotenberg

CMD ["gotenberg", "--api-timeout=180s"]
