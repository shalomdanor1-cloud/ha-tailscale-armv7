ARG BUILD_FROM=alpine:3.20
FROM ${BUILD_FROM}
ARG BUILD_ARCH=armv7
ARG TS_VER=1.106.4
RUN apk add --no-cache ca-certificates jq curl \
 && case "${BUILD_ARCH}" in armv7|armhf) A=arm ;; aarch64) A=arm64 ;; amd64) A=amd64 ;; *) A=arm ;; esac \
 && curl -fsSL "https://pkgs.tailscale.com/stable/tailscale_${TS_VER}_${A}.tgz" -o /tmp/ts.tgz \
 && tar -xzf /tmp/ts.tgz -C /tmp \
 && install -m 0755 /tmp/tailscale_${TS_VER}_${A}/tailscale /tmp/tailscale_${TS_VER}_${A}/tailscaled /usr/local/bin/ \
 && rm -rf /tmp/ts.tgz /tmp/tailscale_*
COPY run.sh /run.sh
RUN chmod +x /run.sh
CMD ["/run.sh"]
