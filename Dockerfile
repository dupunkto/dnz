FROM alpine:3.25

RUN apk add --no-cache dnsmasq docker-cli tini

RUN mkdir -p /etc/dnz/config.d
COPY dnz.sh /usr/local/bin/dnz

ENTRYPOINT ["/sbin/tini", "--", "dnz"]
