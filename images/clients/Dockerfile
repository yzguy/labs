ARG BASE=ubuntu:26.04
FROM ${BASE}
RUN apt-get update \
 && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends \
    iproute2 iputils-ping ca-certificates \
    mtr-tiny netcat-openbsd inetutils-traceroute iperf3 tcpdump dnsutils nmap \
    neovim curl wget lldpd snmp \
 && rm -rf /var/lib/apt/lists/*
# lldpd in the foreground, on lab ports only (not the eth0 management port)
CMD ["lldpd", "-d", "-I", "eth*,!eth0"]
