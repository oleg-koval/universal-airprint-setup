FROM ubuntu:24.04

RUN apt-get update && apt-get install -y \
    cups \
    avahi-daemon \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

COPY config/cupsd.conf /etc/cups/cupsd.conf
COPY config/airprint-brother.service /etc/avahi/services/

RUN chmod 644 /etc/cups/cupsd.conf \
    && chmod 644 /etc/avahi/services/airprint-brother.service

EXPOSE 631

CMD ["/bin/bash", "-c", "/usr/sbin/cupsd -F & /usr/sbin/avahi-daemon; wait"]
