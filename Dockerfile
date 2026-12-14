FROM python:3.13-slim

WORKDIR /app

COPY server.py check_access.py docker-entrypoint.sh ./
COPY web/ web/

RUN useradd --create-home --shell /bin/bash portal \
    && mkdir -p /app/runtime \
    && chmod +x /app/docker-entrypoint.sh \
    && chown -R portal:portal /app

USER portal

ENV PORT=8790
EXPOSE 8790

ENTRYPOINT ["/app/docker-entrypoint.sh"]
