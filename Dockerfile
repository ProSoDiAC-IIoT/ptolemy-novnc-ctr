FROM eclipse-temurin:8-jdk

WORKDIR /opt

# install GUI stack
RUN apt-get update && apt-get install -y \
    git ant gcc make \
    xvfb x11vnc fluxbox \
    wget net-tools \
    python3 \
    tini \
    && rm -rf /var/lib/apt/lists/*

# install noVNC
RUN git clone https://github.com/novnc/noVNC.git /opt/noVNC && \
    git clone https://github.com/novnc/websockify /opt/noVNC/utils/websockify

# build Ptolemy
RUN git clone https://github.com/icyphy/ptII.git
WORKDIR /opt/ptII

RUN export PTII=/opt/ptII && \
    ./configure && \
    $PTII/bin/ant

ENV DISPLAY=:1

# startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 6080

ENTRYPOINT ["/usr/bin/tini", "--"]
CMD ["/start.sh"]
