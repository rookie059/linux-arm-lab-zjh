FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y \
    build-essential git make gcc-arm-linux-gnueabi binutils-arm-linux-gnueabi \
    qemu-system-arm qemu-utils samba dnsmasq iproute2 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /workspace

CMD ["/bin/bash"]