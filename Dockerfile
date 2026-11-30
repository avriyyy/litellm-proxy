FROM ghcr.io/berriai/litellm-database:main-latest
COPY config.yaml /app/config.yaml
CMD ["--config", "/app/config.yaml", "--port", "4000", "--host", "0.0.0.0"]
