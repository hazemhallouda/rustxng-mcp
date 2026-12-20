FROM ghcr.io/rustxng/rustxng:1.0.2

USER root
COPY entrypoint.sh /usr/local/bin/rx-entrypoint.sh
RUN chmod 0755 /usr/local/bin/rx-entrypoint.sh
USER searxng

ENTRYPOINT ["/bin/sh", "/usr/local/bin/rx-entrypoint.sh"]
